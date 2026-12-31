import 'dart:convert';

import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/app_settings_backup.dart';
import 'package:dsh_app/state/artifacts.dart';
import 'package:dsh_app/state/attachments.dart';
import 'package:dsh_app/state/settings_state.dart';
import 'package:dsh_app/ui/settings/app_settings_backup_dialog.dart';
import 'package:dsh_app/ui/share_code/share_out.dart';
import 'package:dsh_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

import '../chat/support/harness.dart' show FakePicker;


const _settings = AppSettings(
  apiKey: 'private-api-key',
  autoApproveCommands: true,
  automaticDiagnostics: true,
  themeMode: ThemeMode.dark,
  hardwareEnterSends: true,
  hideReplyFork: true,
  hideReplyRegenerate: true,
  mobileWebEnterSends: true,
  chatTextScale: 1.125,
  assistantAvatarSize: 32,
  assistantStyle: ThemeAssistantStyle.card,
  chatSuggestions: false,
  showMessageTimes: true,
  holdEmptyFieldToTalk: false,
  sendVoiceOnRelease: true,
  queueDuringTurn: true,
  startNewChat: true,
  foldCompletedTurns: false,
  keepFoldedReplies: true,
  jumpToReplyStart: true,
  hideInlineThinking: true,
  foldAfterLines: 12,
  liveProcessCount: 9001,
  expandProcessDetails: true,
  translateOnExpand: true,
  chatFollowWindow: true,
  chooseShareChat: true,
  webPhoneLayout: false,
);

class _Out extends ShareOut {
  _Out() : super(files: const FilesChannel());

  String? content, savedName, fileMime;

  @override
  Future<String> save(String name, String data, {String? mime}) async {
    savedName = name;
    fileMime = mime;
    content = data;
    return 'Download/$name';
  }
}

class _Preferences extends InMemorySharedPreferencesStore {
  _Preferences() : super.empty();

  String? refused;

  @override
  Future<bool> setValue(String type, String key, Object value) =>
      key == refused ? Future.value(false) : super.setValue(type, key, value);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final l = lookupL10n(AppLocale.zhCN);
  final backup = AppSettingsBackup.encode(_settings);
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  test('portable settings survive restart without changing device permissions', () async {
    final c = ProviderContainer.test();
    final data = jsonDecode(backup);
    data['options']['autoApproveCommands'] = true;
    data['options']['futureSetting'] = 'unrelated';
    final restored = AppSettingsBackup.parse(jsonEncode(data));
    await restored.apply(c.read(settingsProvider.notifier));
    final fresh = ProviderContainer.test();
    await fresh.read(settingsProvider.notifier).ready;
    final settings = fresh.read(settingsProvider);
    expect(AppSettingsBackup.encode(settings), AppSettingsBackup.encode(_settings));
    expect(settings.apiKey, isEmpty);
    expect(settings.chooseShareChat, isTrue);
    expect(settings.autoApproveCommands, isFalse);
    expect(settings.automaticDiagnostics, isFalse);
  });

  test('older backups leave the selected message fold threshold alone', () async {
    final c = ProviderContainer.test();
    final settings = c.read(settingsProvider.notifier);
    await settings.setFoldAfterLines(8);
    await settings.setAssistantStyle(ThemeAssistantStyle.leftRule);
    await settings.setLiveProcessCount(0);
    final data = jsonDecode(backup) as Map<String, dynamic>
      ..remove('assistantStyle')
      ..remove('foldAfterLines')
      ..remove('liveProcessCount');
    await AppSettingsBackup.parse(jsonEncode(data)).apply(settings);
    expect(c.read(settingsProvider).foldAfterLines, 8);
    expect(c.read(settingsProvider).assistantStyle, ThemeAssistantStyle.leftRule);
    expect(c.read(settingsProvider).liveProcessCount, 0);
  });

  test('wrong format, unsupported version and malformed preferences reject the whole file', () {
    for (final change in [
      {'kind': 'profile'},
      {'version': 2},
      {
        'options': {'queueDuringTurn': 'true'},
      },
      {'theme': 'unknown'},
      {'textScale': 7},
      {'avatarSize': -1},
      {'assistantStyle': 'invalid'},
      {'foldAfterLines': -1},
      {'liveProcessCount': -1},
      {'liveProcessCount': 2.5},
    ]) {
      final data = jsonDecode(backup)..addAll(change);
      expect(() => AppSettingsBackup.parse(jsonEncode(data)), throwsFormatException);
    }
  });

  Future<ProviderContainer> pump(WidgetTester tester, _Out out, FakePicker picker) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [shareOutProvider.overrideWithValue(out), attachmentPickerProvider.overrideWithValue(picker)],
        child: MaterialApp(
          locale: AppLocale.zhCN,
          localizationsDelegates: L10n.localizationsDelegates,
          supportedLocales: AppLocale.supported,
          theme: buildLightTheme(),
          home: Scaffold(
            body: Consumer(
              builder: (context, ref, _) =>
                  TextButton(onPressed: () => showAppSettingsBackup(context, ref), child: const Text('Open')),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(tester.element(find.text('Open')), listen: false);
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('export saves portable preferences', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final out =    final out = _Out();
    await pump(tester, out, FakePicker());
    await tap(tester, find.text('Open'));
    await tap(tester, find.text(l.hubBackupSave));
    expect(out.savedName, endsWith('.json'));
    expect(out.fileMime, 'application/json');
    expect(AppSettingsBackup.parse(out.content!).theme, ThemeMode.system);
  });

  testWidgets('a refused preference write reports failure and retry saves the value already on screen', (tester) async {
    final previous = SharedPreferencesStorePlatform.instance;
    final store = _Preferences();
    SharedPreferencesStorePlatform.instance = store;
    addTearDown(() {
      SharedPreferences.resetStatic();
      SharedPreferencesStorePlatform.instance = previous;
    });
    final c = await pump(tester, _Out(), FakePicker()..text = backup);
    Future<void> restore() async {
      await tap(tester, find.text('Open'));
      await tap(tester, find.text(l.hubBackupOpen));
      await tap(tester, find.widgetWithText(FilledButton, l.hubBackupRestore));
    }

    store.refused = 'flutter.assistant_avatar_size';
    await restore();
    expect(find.text(l.hubBackupFailed), findsOneWidget);
    store.refused = 'flutter.chat_suggestions';
    await restore();
    expect(find.text(l.hubBackupFailed), findsOneWidget);
    expect((await store.getAll())['flutter.assistant_avatar_size'], _settings.assistantAvatarSize);
    store.refused = null;
    await restore();
    expect(find.text(l.hubBackupSaved), findsOneWidget);
    expect((await store.getAll())['flutter.chat_suggestions'], _settings.chatSuggestions);
    expect((await store.getAll())['flutter.show_message_times'], _settings.showMessageTimes);
  });

  testWidgets('file picker cancellation, invalid input and declining confirmation leave settings untouched', (
    tester,
  ) async {
    final picker = FakePicker();
    final c = await pump(tester, _Out(), picker);
    Future<void> open(String? text) async {
      picker.text = text;
      await tap(tester, find.text('Open'));
      await tap(tester, find.text(l.hubBackupOpen));
    }

    await open(null);
    expect(find.byType(AlertDialog), findsNothing);
    await open('private-invalid-input');
    expect(find.text(l.hubBackupInvalid), findsOneWidget);
    expect(find.textContaining('private-invalid-input'), findsNothing);
    await open(AppSettingsBackup.encode(_settings));
    await tap(tester, find.text(l.commonCancel));
    expect(c.read(settingsProvider).themeMode, ThemeMode.system);
    await open(backup);
    await tap(tester, find.widgetWithText(FilledButton, l.hubBackupRestore));
    expect(c.read(settingsProvider).themeMode, ThemeMode.dark);
    expect(find.text(l.hubBackupSaved), findsOneWidget);
  });
}
