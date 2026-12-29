// Publishes the diagnostics snapshot where the on-device engine's agent can
// read it: `$DSH_HOME/dsh-app/diagnostics.md`. The app's daemon writes it (the
// Dart side does not know the rootfs), after the engine comes up, when its
// observed connection settles, and whenever the person asks from 设置 → 诊断.

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../runtime/runtime_bridge.dart';
import '../runtime/runtime_state.dart';
import 'diagnostics_bundle.dart';
import 'diagnostics_markdown.dart';
import 'diagnostics_sections.dart';

class PublishedDiagnostics {
  const PublishedDiagnostics({required this.bytes, this.hostPath, this.manual = false});

  final int bytes;
  final bool manual;

  /// Where Android wrote it; for logs only, the agent reads the guest path.
  final String? hostPath;
}

class DiagnosticsPublisher {
  DiagnosticsPublisher({required this.collect, this.collectManual});

  static const channel = MethodChannel('dsh/runtime');

  final Future<DiagnosticsSnapshot> Function(DateTime at) collect;
  final Future<DiagnosticsSnapshot> Function(DateTime at)? collectManual;
  Completer<PublishedDiagnostics?>? _pending;
  bool Function()? _pendingOwner;
  bool _pendingIncludeSystemIme = false;
  bool _publishing = false;
  bool _disposed = false;

  /// Collects, renders and writes the snapshot. Requests made while one is in
  /// flight share one later collection, so an old report cannot finish last.
  /// Null when the owner is disposed, the runtime is absent or writing fails.
  Future<PublishedDiagnostics?> publish({bool Function()? isCurrent, bool includeSystemIme = false}) {
    if (_disposed || isCurrent?.call() == false) return Future.value(null);
    if (_pending case final pending?) {
      // An explicit request is not revoked by a coalesced automatic refresh.
      if (_pendingOwner != null) _pendingOwner = isCurrent;
      _pendingIncludeSystemIme |= includeSystemIme;
      return pending.future;
    }
    final pending = _pending = Completer<PublishedDiagnostics?>();
    _pendingOwner = isCurrent;
    _pendingIncludeSystemIme = includeSystemIme;
    unawaited(_drain());
    return pending.future;
  }

  Future<void> _drain() async {
    if (_publishing) return;
    _publishing = true;
    try {
      while (_pending != null) {
        final pending = _pending!;
        final owner = _pendingOwner;
        final includeSystemIme = _pendingIncludeSystemIme;
        _pending = null;
        _pendingOwner = null;
        _pendingIncludeSystemIme = false;
        try {
          pending.complete(_disposed ? null : await _publish(owner, includeSystemIme));
        } catch (error, stack) {
          pending.completeError(error, stack);
        }
      }
    } finally {
      _publishing = false;
    }
  }

  void dispose() => _disposed = true;

  Future<PublishedDiagnostics?> _publish(bool Function()? isCurrent, bool includeSystemIme) async {
    if (isCurrent?.call() == false) return null;
    final read = includeSystemIme ? collectManual ?? collect : collect;
    final snapshot = await read(DateTime.now());
    if (_disposed || isCurrent?.call() == false) return null;
    final markdown = diagnosticsMarkdown(snapshot);
    try {
      final reply = await channel.invokeMapMethod<Object?, Object?>('publishDiagnostics', {
        'markdown': markdown,
        'manual': includeSystemIme,
        if (!includeSystemIme) ...{
          'sections': diagnosticsSections(snapshot),
          'collectedAt': snapshot.at.toUtc().toIso8601String(),
        },
      });
      if (reply == null) return null;
      final bytes = reply['bytes'];
      return PublishedDiagnostics(
        bytes: bytes is num ? bytes.toInt() : markdown.length,
        manual: includeSystemIme,
        hostPath: reply['path'] is String ? reply['path'] as String : null,
      );
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }
}

final diagnosticsPublisherProvider = Provider<DiagnosticsPublisher>((ref) {
  final publisher = DiagnosticsPublisher(
    collect: (at) => collectDiagnostics(ref, at),
    collectManual: (at) => collectDiagnostics(ref, at, includeSystemIme: true),
  );
  DiagnosticsPublisher.channel.setMethodCallHandler((call) async {
    if (call.method != 'refreshDiagnostics') throw MissingPluginException();
    if (!ref.mounted || ref.read(localRuntimeProvider).status.phase != RuntimePhase.running) return false;
    // A concurrent manual IME publication is not an AI tool refresh. Try one
    // ordinary collection after it; do not mislabel a second manual one as fresh.
    var result = await publisher.publish();
    if (result?.manual == true && ref.mounted) result = await publisher.publish();
    return result != null && !result.manual;
  });
  ref.onDispose(() {
    DiagnosticsPublisher.channel.setMethodCallHandler(null);
    publisher.dispose();
  });
  return publisher;
});
