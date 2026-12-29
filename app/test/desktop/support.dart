// The desktop window over faked providers: the home screen's (test/shell/adaptive), the
// hive's sample hour, this computer with a phone and a computer paired, and the agents a
// computer usually has.

import 'dart:io';
import 'dart:ui' show loadFontFromList;

import 'package:dsh_app/desktop/dsh_presence.dart';
import 'package:dsh_app/desktop/platform.dart';
import 'package:dsh_app/desktop/this_computer.dart';
import 'package:dsh_app/desktop/ui/desktop_layout_state.dart';
import 'package:dsh_app/l10n/l10n.dart';
import 'package:dsh_app/state/adaptive_layout_state.dart';
import 'package:dsh_app/state/agent_backend_state.dart';
import 'package:dsh_app/state/agent_known_state.dart';
import 'package:dsh_app/state/agent_live_state.dart';
import 'package:dsh_app/state/hive_state.dart';
import 'package:dsh_app/state/model_channels_state.dart';
import 'package:dsh_app/ui/chat/chat_screen.dart';
import 'package:dsh_app/ui/common/side_insets.dart';
import 'package:dsh_app/ui/hive/hive_page.dart';
import 'package:dsh_app/ui/shell/home_shell.dart';
import 'package:dsh_app/ui/theme/typography.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import '../chat/support/harness.dart';
import '../hive/hive_sample.dart';
import '../shell/adaptive/support.dart';

final desktopNow = DateTime.fromMillisecondsSinceEpoch(hiveNow);

/// The desktop's own sans (AppType.desktopFamily) from the test fonts, so a desktop test
/// draws letters and not the test engine's boxes.
Future<void> loadDesktopFonts() async {
  final family = AppType.desktopFamily(Platform.operatingSystem);
  if (family == null) return;
  final folder = Platform.environment['DSH_TEST_FONT_DIR'] ?? '/usr/share/fonts/noto-cjk';
  for (final weight in ['Light', 'Regular', 'Bold']) {
    await loadFontFromList(File('$folder/NotoSansCJK-$weight.ttc').readAsBytesSync(), fontFamily: family);
  }
}

/// A window [size] at DPR 1, no system insets, as a computer has; the desktop layout on.
void useDesktop(WidgetTester tester, Size size) {
  debugDesktop = true;
  pairClock = () => desktopNow;
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.view.padding = FakeViewPadding.zero;
  tester.view.viewPadding = FakeViewPadding.zero;
  addTearDown(() {
    tester.view.reset();
    debugDesktop = false;
  });
}

class FakeComputer extends ThisComputerController {
  FakeComputer(this.initial);

  final ThisComputer initial;
  final calls = <String>[];

  @override
  ThisComputer build() => initial;

  @override
  Future<void> retry() async => calls.add('retry');
}

const sampleAgents = [
  AgentBackendInfo(id: 'claude', label: 'Claude Code', acp: false, installed: true, auth: 'ok', version: '2.1.346'),
  AgentBackendInfo(id: 'codex', label: 'Codex', acp: false, installed: true, auth: 'missing', version: '0.177.4'),
  AgentBackendInfo(id: 'acp:agy', label: 'Antigravity', acp: true, installed: false, installVersion: '1.4.0'),
];

class _Known extends KnownAgents {
  _Known(this.items);

  final List<KnownAgent> items;

  @override
  List<KnownAgent> build() => items;
}

const sampleKnownAgents = [
  KnownAgent(id: 'claude', label: 'Claude Code'),
  KnownAgent(id: 'codex', label: 'Codex'),
  KnownAgent(id: 'acp:agy', label: 'Antigravity'),
];

class FixedDesktopLayout extends DesktopLayoutController {
  FixedDesktopLayout(this.initial);

  final DesktopLayout initial;

  @override
  DesktopLayout build() => initial;

  @override
  Future<void> keep() async {}

  @override
  Future<void> setFolded(bool folded) async => state = state.copyWith(folded: folded);
}

class FixedFirstRun extends DesktopFirstRunController {
  FixedFirstRun(this.done);

  final bool done;

  @override
  bool? build() => done;

  @override
  Future<void> finish() async => state = true;
}

class FakeDsh extends DshPresenceController {
  FakeDsh(this.presence);

  final DshPresence? presence;
  final calls = <String>[];

  @override
  Future<DshPresence?> build() async => presence;

  @override
  Future<void> start() async {
    calls.add('start');
    state = AsyncData(DshPresence(installed: true, version: state.value?.version, running: true));
  }

  @override
  Future<void> install() async {
    calls.add('install');
    state = const AsyncData(DshPresence(installed: true, version: '0.3.0'));
  }
}

const sampleDsh = DshPresence(installed: true, version: '0.3.0-rc.1');

List<Override> desktopOverrides({
  String? session = 's1',
  ThisComputer? computer,
  FakeComputer? fake,
  DesktopLayout layout = const DesktopLayout(loaded: true),
  bool persistLayout = false,
  bool firstRunDone = true,
  bool panelOpen = true,
  List<AgentBackendInfo> agents = sampleAgents,
  List<KnownAgent> knownAgents = sampleKnownAgents,
  List<AgentLiveSession> liveAgents = const [],
  List<HiveSource> Function()? hive,
  DshPresence? dsh = sampleDsh,
}) => [
  ...homeOverrides(
    session: session,
    prefs: LayoutPrefs(loaded: true, panelOpen: panelOpen),
  ),
  thisComputerProvider.overrideWith(
    () =>
        fake ??
        FakeComputer(
          computer ??
              ThisComputer(
                phase: ThisComputerPhase.ready,
              ),
        ),
  ),
  desktopLayoutProvider.overrideWith(
    persistLayout ? DesktopLayoutController.new : () => FixedDesktopLayout(layout),
  ),
  desktopFirstRunDoneProvider.overrideWith(() => FixedFirstRun(firstRunDone)),
  // On a computer the App's own device is the computer (hive_state.dart names it so).
  hiveSourcesProvider.overrideWith(
    (ref) => [
      for (final source in (hive ?? hiveSample)())
        source.phone
            ? HiveSource(
                host: source.host,
                name: '这台电脑',
                phone: true,
                view: source.view,
                client: source.client,
                watch: source.watch,
              )
            // The sample's other computer is the one paired in 设备.
            : HiveSource(
                host: source.host,
                name: source.name == '书房电脑' ? '公司电脑' : source.name,
                phone: false,
                view: source.view,
                client: source.client,
                watch: source.watch,
              ),
    ],
  ),
  knownAgentsProvider.overrideWith(() => _Known(knownAgents)),
  hiveClockProvider.overrideWithValue(() => hiveNow),
  agentNewChatCwdProvider.overrideWithValue('/work/dsh-app'),
  agentBackendsProvider.overrideWith((ref) async => AgentBackendsSnapshot(backends: agents, live: liveAgents)),
  agentLiveProvider.overrideWith((ref) async => liveAgents),
  agentHostSettingsProvider.overrideWith((ref) async => null),
  modelChannelsProvider.overrideWith((ref) async => null),
  dshPresenceProvider.overrideWith(() => FakeDsh(dsh)),
];

/// The home screen as the desktop app shows it.
Widget desktopApp({
  Brightness brightness = Brightness.light,
  Locale locale = AppLocale.zhCN,
  required List<Override> overrides,
}) {
  AppLocale.use(locale);
  addTearDown(() => AppLocale.use(AppLocale.zhCN));
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: testTheme(Brightness.light),
      darkTheme: testTheme(Brightness.dark),
      themeMode: brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light,
      locale: locale,
      supportedLocales: AppLocale.supported,
      localizationsDelegates: const [L10n.delegate, ...GlobalMaterialLocalizations.delegates],
      builder: (context, child) => MirroredSideInsets(child: child!),
      home: HomeShell(chatBuilder: (openDrawer) => ChatScreen(onOpenDrawer: openDrawer, backdrop: false)),
    ),
  );
}
