import 'permission_default_repair.dart';
import 'provider_backend.dart';
import 'settings_state.dart';
import 'provider_keys.dart';
import 'workspaces_state.dart';
import '../runtime/container_paths.dart';
import '../l10n/l10n.dart';
import 'dart:async';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../runtime/runtime_bridge.dart';
import '../runtime/runtime_state.dart';
import 'android_features.dart';
import 'hosts_state.dart';

class HostConnection {
  const HostConnection({required this.client, this.isLocal = true, this.kind = HostKind.local, this.hostId, this.name, this.workingDirectory, this.hasDsh = true, this.labelOverride});
  final DshClient client;
  final String? labelOverride;
  final bool isLocal;
  final HostKind kind;
  final String? hostId;
  final String? name;
  final String? workingDirectory;
  final bool hasDsh;
  String get label => labelOverride ?? hostLabel(kind, name);
  bool get isThisComputer => kind == HostKind.computer;
  bool get isThisDevice => true;
}

typedef LocalClientConnector = Future<DshClient> Function({required Uri baseUri, required String token});

/// [DshClient.connect]; tests swap it to decide when a connect finishes.
final localClientConnectorProvider = Provider<LocalClientConnector>((ref) {
  // The HAP worker can stall before it returns a list. Keep the same HTTP
  // endpoints and decoding on the main isolate there.
  final backgroundLists = ref.watch(operatingSystemProvider) != 'ohos';
  return ({required baseUri, required token}) =>
      DshClient.connect(baseUri: baseUri, token: token, backgroundLists: backgroundLists, startMux: false);
});

/// Connects to the local `dsh web` once the native runtime reports it running.
class LocalConnectionController extends AsyncNotifier<HostConnection?> {
  @override
  Future<HostConnection?> build() async {
    // This build's ref: `ref` always points at the newest build, so only
    // `r.mounted` tells that a token change superseded this one.
    final r = ref;
    // Riverpod's own retries give up after a while; resume and network
    // changes try a failed connect again.
    final kicks = r.read(networkKicksProvider).listen((_) {
      if (!r.mounted) return;
      final mux = state.value?.client.mux;
      if (state.hasError && !state.isLoading) {
        r.invalidateSelf();
      } else if (mux != null &&
          (mux.state == DshConnectionState.reconnecting || mux.state == DshConnectionState.unauthorized)) {
        // The native engine can restart while the app is away. A missed event
        // leaves the old client retrying a stale port or holding a rejected token.
        unawaited(r.read(localRuntimeProvider.notifier).refreshStatus());
        // Skip a pending backoff, but never retry a rejected credential. A new
        // endpoint from the status query replaces this client via the watch below.
        if (mux.state == DshConnectionState.reconnecting && mux.waitingToRetry) mux.reconnect();
      }
    });
    r.onDispose(() => unawaited(kicks.cancel()));
    final endpoint = r.watch(
      localRuntimeProvider.select((s) {
        final st = s.status;
        return st.phase == RuntimePhase.running ? (st.baseUrl, st.token) : (null, null);
      }),
    );
    final (baseUrl, token) = endpoint;
    if (baseUrl == null || token == null) return null;

    if (ContainerPaths.enabled) {
      final paths = await ContainerPaths.refresh();
      if (!r.mounted) return null;
      if (r.read(activeHostProvider).isLocal) {
        await r.read(workspacePrefsProvider.notifier).relocate(paths);
      }
      if (!r.mounted) return null;
    }

    final client = await r.read(localClientConnectorProvider)(baseUri: Uri.parse(baseUrl), token: token);
    if (!r.mounted) {
      await client.close();
      return null;
    }
    r.onDispose(() => unawaited(client.close()));
    (Object, StackTrace)? readyFailure;
    final ready = client.mux.ready(timeout: const Duration(seconds: 20));
    unawaited(
      ready.then<void>(
        (_) {},
        onError: (Object error, StackTrace stack) {
          readyFailure = (error, stack);
          // Error/retry states retain their previous value. Retire our published
          // connection before closing it, without changing an unpublished build.
          if (r.mounted && identical(state.value?.client, client)) {
            state = const AsyncData(null);
          }
          unawaited(client.close());
        },
      ),
    );

    // Keep DSH's own credential store in sync with the key saved in the app.
    r.listen(settingsProvider.select((s) => s.apiKey), (prev, next) {
      if (next == prev) return;
      if (next.isNotEmpty) {
        unawaited(_pushKey(client, next));
      } else if (prev != null && prev.isNotEmpty) {
        unawaited(client.clearProviderKey().catchError((_) {}));
      }
    });
    final apiKey = r.read(settingsProvider).apiKey;
    if (apiKey.isNotEmpty) await _pushKey(client, apiKey);
    if (!r.mounted) return null;
    if (readyFailure case final failure?) Error.throwWithStackTrace(failure.$1, failure.$2);
    final connection = HostConnection(client: client, isLocal: true);
    // HTTP is usable now; keep build pending so ready failures retain Riverpod's retry policy.
    state = AsyncData(connection);
    await ready;
    if (!r.mounted) return null;
    // Custom providers' keys kept on the phone go back in where the engine
    // lost them; never awaited (the catalog refreshes when they land).
    unawaited(
      healProviderKeys(
        ClientProviderBackend(client, isLocal: true, hostLabel: appL10n.commonThisPhone),
        r.read(providerKeyVaultProvider),
      ).catchError((_) => const <String>[]),
    );
    // An Auto default an older app saved keeps DSH's permission presets from
    // starting; it comes out once, with a restart.
    unawaited(clearAutoDefaultPreset(r.container));

    return connection;
  }

  Future<void> _pushKey(DshClient client, String key) async {
    try {
      await client.setProviderKey(key);
    } catch (_) {
      // Rejected when the launch environment already provides the key; harmless.
    }
  }
}

final localConnectionProvider = AsyncNotifierProvider<LocalConnectionController, HostConnection?>(LocalConnectionController.new);
final thisHostDshConnectionProvider = FutureProvider<HostConnection?>((ref) async => null);

final activeConnectionProvider = Provider<AsyncValue<HostConnection?>>(
  (ref) => ref.watch(activeHostProvider).isThisComputer
      ? ref.watch(thisHostDshConnectionProvider)
      : ref.watch(localConnectionProvider),
);

final passiveActiveConnectionProvider = Provider<HostConnection?>(
  (ref) => ref.watch(activeConnectionProvider).value,
);
final networkKicksProvider = Provider<Stream<void>>((ref) => const Stream.empty());
final thisHostAgentsConnectionProvider = Provider<HostConnection?>((ref) => null);
final hostNameProvider = Provider.autoDispose.family<String?, HostRef>((ref, host) => null);


class _ConnectionDiagnostics {
  Map<String, Object?> get snapshot => const {};
  void dispose() {}
}
final connectionDiagnosticsProvider = Provider<_ConnectionDiagnostics>((ref) {
  final value = _ConnectionDiagnostics();
  ref.onDispose(value.dispose);
  return value;
});
bool watchActiveConnectionStarted(Ref ref) => ref.exists(activeConnectionProvider);
