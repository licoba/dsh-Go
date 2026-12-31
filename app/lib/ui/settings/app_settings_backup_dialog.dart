import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../state/app_settings_backup.dart';
import '../../state/artifacts.dart' show savedInChosenPlace, saveWindowDismissed;
import '../../state/attachments.dart';
import '../../state/settings_state.dart';
import '../common/app_dialog.dart';
import '../common/brief_notice.dart';
import '../share_code/share_out.dart';

enum _BackupAction { save, open }

Future<void> showAppSettingsBackup(BuildContext context, WidgetRef ref) async {
  final l = context.l10n;
  final action = await showAppDialog<_BackupAction>(
    context: context,
    builder: (dialog) => AlertDialog(
      scrollable: true,
      title: Text(l.hubBackupTitle),
      content: Text(l.hubBackupInfo),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialog), child: Text(l.commonCancel)),
        TextButton(onPressed: () => Navigator.pop(dialog, _BackupAction.open), child: Text(l.hubBackupOpen)),
        FilledButton(onPressed: () => Navigator.pop(dialog, _BackupAction.save), child: Text(l.hubBackupSave)),
      ],
    ),
  );
  if (action == null || !context.mounted) return;

  final messenger = ScaffoldMessenger.of(context);
  final settings = ref.read(settingsProvider.notifier);
  if (action != _BackupAction.open) {
    try {
      await settings.ready;
      if (!context.mounted) return;
      final text = AppSettingsBackup.encode(ref.read(settingsProvider));
      final where = await ref.read(shareOutProvider).save('dsh-go-settings.json', text, mime: 'application/json');
      if (messenger.mounted) {
        messenger.showBriefNotice(savedInChosenPlace(where) ? l.harmonySaved : l.featuresExportSavedTo(where));
      }
    } catch (error) {
      if (messenger.mounted && !saveWindowDismissed(error)) messenger.showBriefNotice(l.commonSaveFailedRetry);
    }
    return;
  }

  final AppSettingsBackup backup;
  try {
    final text = await ref.read(attachmentPickerProvider).pickTextFile(maxBytes: 1024 * 1024);
    if (text == null || !context.mounted) return;
    backup = AppSettingsBackup.parse(text);
  } catch (error) {
    if (messenger.mounted && !saveWindowDismissed(error)) {
      messenger.showBriefNotice(error is FormatException ? l.hubBackupInvalid : l.chatReadFailed);
    }
    return;
  }
  final confirmed = await showAppDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      scrollable: true,
      title: Text(l.hubBackupRestore),
      content: Text(l.hubBackupConfirm),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialog), child: Text(l.commonCancel)),
        FilledButton(onPressed: () => Navigator.pop(dialog, true), child: Text(l.hubBackupRestore)),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;
  try {
    final ok = await backup.apply(settings);
    if (messenger.mounted) messenger.showBriefNotice(ok ? l.hubBackupSaved : l.hubBackupFailed);
  } catch (_) {
    if (messenger.mounted) messenger.showBriefNotice(l.hubBackupFailed);
  }
}
