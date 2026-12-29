import 'dart:convert';
import 'dart:io';

import 'package:dsh_app/companion/social/social_card_codec.dart';
import 'package:dsh_app/companion/social/social_identity.dart';
import 'package:dsh_app/companion/social/social_models.dart';
import 'package:dsh_app/secrets/secret_store.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const codec = SocialCardCodec();
  final fixture = jsonDecode(File('test/fixtures/social/fish_card_v2.json').readAsStringSync()) as Map<String, dynamic>;

  test('concurrent first use persists one identity, restored with the same keys', () async {
    final store = MemorySecretStore();
    final identities = await Future.wait([SocialIdentity.load(store), SocialIdentity.load(store)]);
    final restored = await SocialIdentity.load(MemorySecretStore(store.values));
    expect(store.values.keys, [socialIdentityKey]);
    for (final identity in [...identities, restored]) {
      expect(identity.fishId, identities.first.fishId);
      expect(identity.publicKey, identities.first.publicKey);
      expect(identity.signingKey, identities.first.signingKey);
      final signature = await identity.sign([1, 2]);
      expect(await SocialIdentity.verify([1, 2], signature: signature, signingKey: restored.signingKey), isTrue);
    }
    final differentPhone = await SocialIdentity.load(MemorySecretStore());
    expect(differentPhone.fishId, isNot(restored.fishId));
    expect(differentPhone.publicKey, isNot(restored.publicKey));
  });

  test('unreadable saved identity is preserved; loads recover when the store is repaired', () async {
    final store = MemorySecretStore({socialIdentityKey: 'incomplete'});
    await expectLater(SocialIdentity.load(store), throwsFormatException);
    expect(store.values[socialIdentityKey], 'incomplete');
    await store.delete(socialIdentityKey);
    final restored = await SocialIdentity.load(store);
    expect(restored.fishId.length, 20);
  });

  test('Node fixture and local signing agree on canonical bytes, identifiers and signature', () async {
    final wire = fixture['card'] as Map<String, dynamic>;
    final decoded = await codec.verify(wire);
    final unsigned = {...wire}..remove('signature');
    expect(canonicalSocialJson(unsigned), fixture['canonicalUnsigned']);
    expect(decoded.card.fishId, 'd7a11e555b7954378658');
    final synthetic = MemorySecretStore({
      socialIdentityKey: jsonEncode({
        'ed25519': encodeSocialBase64(List.generate(32, (i) => i)),
        'x25519': encodeSocialBase64(List.generate(32, (i) => i + 32)),
      }),
    });
    final signed = await codec.sign(
      decoded.card,
      await SocialIdentity.load(synthetic),
      updatedAtMs: decoded.updatedAtMs,
    );
    expect(signed.canonical, decoded.canonical);
    final copy = signed.json..['fishName'] = 'changed';
    await expectLater(codec.verify(copy), throwsFormatException);
    expect(signed.card.fishName, '小汐🐳');
    await expectLater(codec.verify({...wire, 'fishId': '00000000000000000000'}), throwsFormatException);
  });

  test('UTF-16 key order, standard escapes, non-ASCII and integers', () {
    expect(
      canonicalSocialJson({
        '\ue000': 2,
        '😀': 1,
        'a': [true, null, '"\n中'],
      }),
      '{"a":[true,null,"\\"\\n中"],"😀":1,"\ue000":2}',
    );
    expect(() => canonicalSocialJson({'at': 1.25}), throwsFormatException);
    expect(() => decodeSocialBase64('AA==', 1), throwsFormatException);
    expect(() => decodeSocialBase64('AB', 1), throwsFormatException);
  });

  test('wire limit includes the signature; text limits count Unicode code points', () async {
    final id = await SocialIdentity.load(MemorySecretStore());
    String whales(int count) => List.filled(count, '🐋').join();
    final base = SocialCard(fishId: id.fishId, fishName: whales(24), ownerAlias: whales(24));
    final boundary = base.copyWith(
      publicPersona: whales(60),
      greetingLine: whales(30),
      tags: List.filled(3, whales(12)),
    );
    expect((await codec.sign(boundary, id, updatedAtMs: 1)).card.tags.length, 3);
    for (final tooLong in [
      base.copyWith(fishName: whales(25)),
      base.copyWith(ownerAlias: whales(25)),
      base.copyWith(publicPersona: whales(61)),
      base.copyWith(greetingLine: whales(31)),
      base.copyWith(tags: [whales(13)]),
      base.copyWith(tags: List.filled(4, 'a')),
    ]) {
      await expectLater(codec.sign(tooLong, id, updatedAtMs: 1), throwsFormatException);
    }
    final normal = (await codec.sign(base, id, updatedAtMs: 1)).json;
    Future<Map<String, dynamic>> padded(int size) async {
      final wire = {...normal, 'githubLogin': ''};
      final pad = size - utf8.encode(canonicalSocialJson(wire)).length;
      wire['githubLogin'] = List.filled(pad, 'g').join();
      wire.remove('signature');
      wire['signature'] = await id.sign(utf8.encode(canonicalSocialJson(wire)));
      return wire;
    }

    expect((await codec.verify(await padded(8192))).card.fishName, whales(24));
    await expectLater(codec.verify(await padded(8193)), throwsFormatException);
  });
}
