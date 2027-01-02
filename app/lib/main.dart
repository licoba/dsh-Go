import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'desktop/host_sign_in.dart' show hostSignInProvider;
import 'desktop/local_computer.dart' show LocalComputerController, localHostProvider, thisComputerOverrides;
import 'desktop/platform.dart';
import 'desktop/this_computer.dart' show thisComputerProvider;
import 'desktop/ui/window_controls.dart' show windowControlsProvider;
import 'desktop/window.dart';
import 'dev/frame_probe.dart';
import 'diagnostics/app_error_log.dart';
import 'feel/feel.dart';
import 'links/page_links.dart' show registerPageLink, tavernPageLink;
import 'runtime/local_paths.dart';
import 'state/agent_backend_state.dart' show AgentBackendChoiceController;
import 'state/attachments.dart' show configureAndroidPhotoPicker;
import 'state/hosts_state.dart' show HostRef;
import 'state/locale_state.dart';
import 'ui/settings/font_licenses.dart';
import 'ui/common/third_party_licenses.dart';
import 'ui/tavern/tavern_home_page.dart';
import 'ui/theme/theme.dart';

Future<void> main([List<String> args = const []]) => runWithFrameProbe(() => _startApp(args));

Future<void> _startApp([List<String> args = const []]) async {
  if (!frameProbeEnabled) SteadyFrameBinding();
  WidgetsFlutterBinding.ensureInitialized();
  appErrorCapture.install();
  configureAndroidPhotoPicker();
  await preloadFirstFrame();
  // MIT / OFL notices must ship with the APK, not just the sources.
  // 声音与触感: the stored choices first; the remaining 16 WAVs
  // defer until after the first frame.
  unawaited(Feel.load(deferRest: true));
  registerThirdPartyLicenses();
  registerFontLicenses();
  // dshgo://open/tavern: the page lives in ui/, which links/ does not import.
  registerPageLink(tavernPageLink, () => const TavernHomePage());
  // Edge-to-edge with transparent system bars; pages refine the icon brightness
  // through AnnotatedRegion(dshSystemOverlay(...)).
  if (isDesktop) {
    // No system bars to colour; the window is set up (frameless, remembered place, tray) first.
    await DesktopWindow.instance.init(startMinimized: args.contains('--minimized'));
    final container = ProviderContainer(
      overrides: [...thisComputerOverrides(), windowControlsProvider.overrideWithValue(DesktopWindow.instance)],
    );
    container.listen(hostSignInProvider, (_, _) {});
    DesktopWindow.instance.onBeforeQuit = () => container.exists(thisComputerProvider)
        ? (container.read(thisComputerProvider.notifier) as LocalComputerController).stopForQuit()
        : container.read(localHostProvider).stop();
    runApp(DesktopWindow.instance.withTickerMode(UncontrolledProviderScope(container: container, child: const DshApp())));
  } else {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(dshSystemOverlay(PlatformDispatcher.instance.platformBrightness));
    runApp(const ProviderScope(child: DshApp()));
  }
  _scheduleDeferredWarmup();
}

Future<void> preloadFirstFrame() async {
  // Load the small set of state needed to build the first page.
  await Future.wait([
    AppLanguageController.load(),
    LocalPaths.load(),
    AgentBackendChoiceController.preload(defaultHost: isDesktop ? HostRef.thisComputer : HostRef.local),
  ]);
}

void _scheduleDeferredWarmup() {
  void runWarmup() {
    unawaited(Feel.loadRestSounds());
  }

  WidgetsBinding.instance.addPostFrameCallback((_) => runWarmup());
}
