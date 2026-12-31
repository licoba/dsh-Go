import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/share_code/conversation_share.dart';
import 'package:dsh_app/share_code/share_code_state.dart';
import 'package:dsh_app/share_code/share_codec.dart';
import 'package:dsh_app/share_code/share_link.dart';
import 'package:dsh_app/share_code/share_models.dart';
import 'package:dsh_app/state/settings_state.dart';
import 'package:dsh_app/ui/replay/replay_page.dart';
import 'package:dsh_app/ui/share_code/import_sheet.dart';
import 'package:dsh_app/ui/share_code/share_code_host.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import '../chat/support/harness.dart';

Future<BuildContext> _pump(WidgetTester tester, {List<Override> overrides = const []}) async {
  usePhoneView(tester);
  late BuildContext opener;
  await tester.pumpWidget(
    testApp(
      Builder(
        builder: (context) {
          opener = context;
          return const Scaffold(body: Text('Home'));
        },
      ),
      overrides: [
        settingsProvider.overrideWith(() => TestSettings()),
        importTargetsProvider.overrideWithValue(const []),
        ...overrides,
      ],
    ),
  );
  return opener;
}

Future<void> _until(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 250 && finder.evaluate().isEmpty; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
    await tester.pump(const Duration(milliseconds: 16));
  }
  expect(finder, findsOneWidget);
}

Future<File> _file(WidgetTester tester, List<int> bytes) async {
  final dir = (await tester.runAsync(() => Directory.systemTemp.createTemp('share-decode-')))!;
  addTearDown(() => dir.deleteSync(recursive: true));
  return File('${dir.path}/share.dshgo')..writeAsBytesSync(bytes);
}

void main() {
  tearDown(() => AppLocale.use(AppLocale.zhCN));
  final png = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAQAAAAECAYAAACp8Z5+AAAAEklEQVR4nGPwTt/yHxkzkC4AAAPnJlH/osXzAAAAAElFTkSuQmCC',
  );
  final asset = ConversationAsset.of(png, mediaType: 'image/png');
  final share = ConversationShare(
    title: '',
    start: DateTime.utc(2026, 11, 11),
    entries: [
      UserEntry(
        t: 0,
        text: '你好 👋',
        images: [
          ImageRef(id: asset.id),
          const ImageRef(id: 'AAAAAAAAAAAA'),
        ],
      ),
    ],
  );
  final envelope = jsonDecode(encodeConversationFile(share, [asset])) as Map<String, dynamic>;
  (envelope['assets'] as Map)['AAAAAAAAAAAA'] = asset.toJson(); // Wrong hash: must still be dropped.
  final bytes = utf8.encode(jsonEncode(envelope));

  {
    testWidgets('file decode preserves English fallback, Unicode and checked assets', (
      tester,
    ) async {
      AppLocale.use(AppLocale.en);
      final opener = await _pump(tester);
      unawaited(openShareFile(opener, await _file(tester, bytes)));
      await _until(tester, find.byType(ReplayPage));
      final page = tester.widget<ReplayPage>(find.byType(ReplayPage));
      expect(page.share.title, appL10n.pluginsChat);
      expect(page.share.entries.single.toJson()['text'], '你好 👋');
      expect(page.assets.keys, [asset.id]);
      expect(page.assets[asset.id]!.bytes, png);
    });
  }

  testWidgets('settings opens a profile in the normal confirmation sheet from a streamed pick', (tester) async {
    const profile = ProfileShare(
      name: 'Synthetic',
      settings: {
        'ui-chat': {'value': 1},
      },
    );
    final bytes = utf8.encode(encodeShareFile(profile));
    final opener = await _pump(tester);
    unawaited(
      pickProfileShare(opener, pick: () async => Stream.fromIterable([bytes.take(7).toList(), bytes.sublist(7)])),
    );
    await _until(tester, find.byType(ShareImportSheet));
    final sheet = tester.widget<ShareImportSheet>(find.byType(ShareImportSheet));
    expect(sheet.payload.toJson(), profile.toJson());
    expect(sheet.origin, ShareOrigin.file);
    expect(find.byType(ReplayPage), findsNothing);
  });

  testWidgets('a UTF-8 SKILL.md opens a single validated skill for review', (tester) async {
    final opener = await _pump(tester);
    const text = '---\r\nname: "weekly"\r\ndescription: 每周\r\n---\r\n内容';
    final bytes = [0xef, 0xbb, 0xbf, ...utf8.encode(text)];
    unawaited(pickProfileShare(opener, skillsOnly: true, pick: () async => Stream.value(bytes)));
    await _until(tester, find.byType(ShareImportSheet));
    final sheet = tester.widget<ShareImportSheet>(find.byType(ShareImportSheet));
    final skill = (sheet.payload as ProfileShare).skills.single;
    expect(skill.name, 'weekly');
    expect(skill.files, {'SKILL.md': text});
    expect(sheet.origin, ShareOrigin.file);
  });

  testWidgets('the skills picker omits unrelated profile settings and plugins', (tester) async {
    final opener = await _pump(tester);
    const skill = SharedSkill(name: 'weekly', files: {'SKILL.md': 'summary', 'refs/intro.md': 'notes'});
    const profile = ProfileShare(
      skills: [skill],
      plugins: [SharedPlugin(name: 'test-bundle', source: PluginSourceKind.official)],
      settings: {
        'ui-chat': {'value': 1},
      },
      agentsMd: 'other content',
    );
    final bytes = utf8.encode(encodeShareFile(profile));
    unawaited(pickProfileShare(opener, skillsOnly: true, pick: () async => Stream.value(bytes)));
    await _until(tester, find.byType(ShareImportSheet));
    final sheet = tester.widget<ShareImportSheet>(find.byType(ShareImportSheet));
    expect(sheet.payload.toJson(), const ProfileShare(skills: [skill]).toJson());
  });

  for (final text in [
    '---\nname: ../weekly\n---\nbody',
    '---\ndescription: no-name\n---\nbody',
    encodeShareFile(const ProfileShare(agentsMd: 'nothing else')),
  ]) {
    testWidgets('the skills picker rejects invalid or missing skills: 0', (tester) async {
      final opener = await _pump(tester);
      unawaited(pickProfileShare(opener, skillsOnly: true, pick: () async => Stream.value(utf8.encode(text))));
      await _until(tester, find.text(appL10n.featuresSkillImportHint));
      expect(find.byType(ShareImportSheet), findsNothing);
    });
  }

  testWidgets('profile picker cancellation does nothing and a plugin never opens for installation', (tester) async {
    final opener = await _pump(tester);
    await pickProfileShare(opener, pick: () async => null);
    expect(find.byType(SnackBar), findsNothing);
    const plugin = PluginShare(SharedPlugin(name: 'test-bundle', source: PluginSourceKind.official));
    final bytes = utf8.encode(encodeShareFile(plugin).replaceFirst('"plugin"', '"profile"'));
    unawaited(pickProfileShare(opener, pick: () async => Stream.value(bytes)));
    await _until(tester, find.text(appL10n.pluginsShareUnusable));
    expect(find.byType(ShareImportSheet), findsNothing);
    expect(find.byType(ReplayPage), findsNothing);
  });

  testWidgets('a non-UTF8 file retains the file-read error', (tester) async {
    final opener = await _pump(tester);
    unawaited(openShareFile(opener, await _file(tester, [0xff, 0xfe, 0x00])));
    await _until(tester, find.text(appL10n.pluginsShareFileReadFailed));
    expect(find.byType(ReplayPage), findsNothing);
  });

  for (final payload in <SharePayload>[
    const PluginShare(SharedPlugin(name: 'test-bundle', source: PluginSourceKind.official)),
    const ProfileShare(
      name: 'Synthetic profile',
      settings: {
        'ui-chat': {'value': 1},
      },
    ),
  ]) {
    testWidgets('${payload.kind.name} still reaches its confirm sheet without an install', (tester) async {
      final opener = await _pump(tester);
      unawaited(openShareLink(opener, ShareLink.inline(payload.kind, encodeShareCode(payload))));
      await _until(tester, find.byType(ShareImportSheet));
      expect(tester.widget<ShareImportSheet>(find.byType(ShareImportSheet)).payload.toJson(), payload.toJson());
      expect(find.byType(ReplayPage), findsNothing);
    });
  }

  testWidgets('a file beyond the existing size cap is refused', (tester) async {
    final opener = await _pump(tester);
    unawaited(openShareFile(opener, await _file(tester, Uint8List(maxConversationFileBytes * 2 + 1))));
    await _until(tester, find.text(appL10n.pluginsShareDamaged));
    expect(find.byType(ReplayPage), findsNothing);
  });
}
