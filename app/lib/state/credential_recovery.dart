// 清除已保存的密钥, HarmonyOS only: the way out when the credential vault
// can't be decrypted or its system key is gone (app/ohos/secrets.md). Every
// save fails until then, and nothing clears it without the person asking
// (ui/settings/credential_recovery_dialog.dart).

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../companion/social/companion_social_controller.dart' show socialStoreProvider;
import '../companion/social/social_identity.dart';
import '../companion/social/social_models.dart' show companionSocialProvider;
import '../forum/forum_auth.dart';
import '../secrets/secure_storage.dart';
import 'android_features.dart';
import 'read_list_epoch.dart';
import 'settings_state.dart';

final credentialStorageProvider = Provider<AppSecureStorage>(
  (ref) => AppSecureStorage.forPlatform(ref.watch(operatingSystemProvider)),
);

/// Whether the saved credentials can't be read right now. Reading any key
/// authenticates the whole vault, and this one holds nothing, so no secret comes
/// over the channel. Never asks anything off HarmonyOS.
final credentialsUnreadableProvider = FutureProvider.autoDispose<bool>((ref) async {
  if (ref.watch(operatingSystemProvider) != 'ohos') return false;
  try {
    await ref.watch(credentialStorageProvider).read(key: 'credential_recovery_probe');
    return false;
  } catch (e) {
    return credentialsUnreadable(e);
  }
});

final credentialRecoveryProvider = Provider<CredentialRecovery>(CredentialRecovery.new);

class CredentialRecovery {
  const CredentialRecovery(this._ref);

  final Ref _ref;

  /// Call only after the person confirmed. Throws what the vault reports.
  ///
  Future<void> recover() async {
    await SocialIdentity.recoverStorage(
      _ref.read(socialIdentityStoreProvider),
      () => _ref.read(credentialStorageProvider).recover(confirmed: true),
      _release,
    );
    _ref.invalidate(credentialsUnreadableProvider);
    await _ref.read(settingsProvider.notifier).reloadCredentials();
  }

  void _release() {
    _ref.read(readListCredentialEpochProvider.notifier).advance();
    _ref
      ..invalidate(companionSocialProvider)
      ..invalidate(socialStoreProvider)
      ..invalidate(socialIdentityProvider)
      ..invalidate(forumAuthProvider);
  }
}
