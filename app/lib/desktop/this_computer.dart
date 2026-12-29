// This computer as the desktop app's screens see it (docs/design/desktop.md): its host, its
// gateway and what pairs a phone with it.

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



enum ThisComputerPhase { starting, ready, failed }

@immutable
class ThisComputer {
  const ThisComputer({
    this.phase = ThisComputerPhase.starting,
    this.error,
    this.hostEpoch = 0,
  });

  final ThisComputerPhase phase;


  final Object? error;

  /// Incremented whenever the local host restarts so listeners (e.g. DSH presence) notice a fresh host even if its gateway state matches.
  final int hostEpoch;

  @override
  bool operator ==(Object other) =>
      other is ThisComputer &&
      phase == other.phase &&
      error == other.error &&
      hostEpoch == other.hostEpoch;

  @override
  int get hashCode => Object.hash(phase, error, hostEpoch);
}

abstract class ThisComputerController extends Notifier<ThisComputer> {
  /// Tries again after [ThisComputerPhase.failed].
  Future<void> retry();

}

/// The desktop app gives the real one (app/lib/desktop/local_computer.dart); tests a fake.
final thisComputerProvider = NotifierProvider<ThisComputerController, ThisComputer>(
  () => throw UnimplementedError('only on a computer'),
);
