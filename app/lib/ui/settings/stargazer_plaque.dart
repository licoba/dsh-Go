import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../state/easter_egg_state.dart';
import '../../state/stargazer_verify_state.dart';
import '../../state/workshop_account_state.dart';
import '../theme/app_icons.dart';
import '../theme/theme.dart';
import '../workshop/workshop_sign_in.dart' show showGitHubSignInSheet;
import 'settings_widgets.dart' show SettingsTile;
import 'voxel_badge.dart';

/// Quiet, understated version + star indicator on the Settings Hub's About row.
class StargazerHubPill extends StatelessWidget {
  const StargazerHubPill({super.key, required this.version});

  final String version;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final starColor = dark ? const Color(0xFFEAB308) : const Color(0xFFB45309);
    return Row(
      key: const ValueKey('settings-hub-stargazer-pill'),
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(AppIcons.favoriteActive, size: 13, color: starColor),
        const SizedBox(width: 5),
        Text(version, style: AppType.tabular(theme.textTheme.bodyMedium!)),
      ],
    );
  }
}

/// Compact 3D Voxel Tag thumbnail for the Keepsake Cabinet row.
class StargazerMedallion extends StatelessWidget {
  const StargazerMedallion({
    super.key,
    this.size = 50,
    required this.lit,
    this.handle = 'STAR',
    this.year = '2026',
  });

  final double size;
  final bool lit;
  final String handle;
  final String year;

  @override
  Widget build(BuildContext context) => VoxelTagView(
    size: size,
    lit: lit,
    yaw: -0.36,
    pitch: 0.14,
    handle: handle,
    year: year,
    showShadow: false,
  );
}

class StargazerVerifyTile extends ConsumerWidget {
  const StargazerVerifyTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final medal = ref.watch(easterEggProvider.select((state) => state.stargazer));
    final account = ref.watch(workshopAccountProvider);
    final verify = ref.watch(stargazerVerifyProvider);
    final login = account.login;
    final status = switch (verify.phase) {
      StargazerVerifyPhase.checking => l10n.stargazerChecking(verify.checkedLogin!),
      StargazerVerifyPhase.notStarred => l10n.stargazerNotYetStarred(verify.checkedLogin!),
      StargazerVerifyPhase.unconfigured => l10n.stargazerUnconfigured,
      StargazerVerifyPhase.networkError => l10n.stargazerNetworkError,
      _ => null,
    };
    return SettingsTile(
      key: const ValueKey('stargazer-verify-primary'),
      icon: medal == null ? AppIcons.starProject : AppIcons.favoriteActive,
      title: medal != null
          ? l10n.stargazerBadgeTitle
          : login == null
          ? l10n.stargazerConnectAndVerify
          : l10n.stargazerVerifySignedIn(login),
      subtitle: medal == null ? status : l10n.stargazerBadgeDesc(medal.login),
      onTap: medal != null || verify.phase == StargazerVerifyPhase.checking
          ? null
          : () => _verify(context, ref),
    );
  }

  Future<void> _verify(BuildContext context, WidgetRef ref) async {
    if (ref.read(workshopAccountProvider).phase != WorkshopAccountPhase.signedIn) {
      final l10n = context.l10n;
      await showGitHubSignInSheet(
        context,
        account: workshopAccountProvider,
        title: l10n.stargazerSignInTitle,
        lead: l10n.stargazerSignInLead,
      );
      if (!context.mounted || ref.read(workshopAccountProvider).phase != WorkshopAccountPhase.signedIn) return;
    }
    await ref.read(stargazerVerifyProvider.notifier).verifySignedInAccount();
  }
}
