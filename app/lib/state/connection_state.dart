import 'dart:async';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../runtime/runtime_bridge.dart';
import '../runtime/runtime_state.dart';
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
  bool get isThisComputer => false;
  bool get isThisDevice => true;
}

typedef LocalClientConnector = Future<DshClient> Function({required Uri baseUri, required String token});
final localClientConnectorProvider = Provider<LocalClientConnector>((ref) => ({required baseUri, required token}) => DshClient.connect(baseUri: baseUri, token: token, backgroundLists: true, startMux: false));
class LocalConnectionController extends AsyncNotifier<HostConnection?> {
  @override Future<HostConnection?> build() async {
    final endpoint = ref.watch(localRuntimeProvider.select((s) => s.status.phase == RuntimePhase.running ? (s.status.baseUrl, s.status.token) : (null, null)));
    final (baseUrl, token) = endpoint;
    if (baseUrl == null || token == null) return null;
    final client = await ref.read(localClientConnectorProvider)(baseUri: Uri.parse(baseUrl), token: token);
    ref.onDispose(() => unawaited(client.close()));
    return HostConnection(client: client);
  }
}
final localConnectionProvider = AsyncNotifierProvider<LocalConnectionController, HostConnection?>(LocalConnectionController.new);
final activeConnectionProvider = Provider<AsyncValue<HostConnection?>>((ref) => ref.watch(localConnectionProvider));
final passiveActiveConnectionProvider = Provider<HostConnection?>((ref) => ref.watch(localConnectionProvider).value);
final networkKicksProvider = Provider<Stream<void>>((ref) => const Stream.empty());
final thisHostPlaceProvider = Provider<dynamic>((ref) => null);
final thisHostAgentsConnectionProvider = Provider<HostConnection?>((ref) => null);
final remoteConnectionProvider = AsyncNotifierProvider.autoDispose<LocalConnectionController, HostConnection?>(LocalConnectionController.new);
final hostNameProvider = Provider.autoDispose.family<String?, HostRef>((ref, host) => null);
final hostLinkProvider = Provider.autoDispose.family<Object?, HostRef>((ref, host) => null);
final hostLinkStatusProvider = StreamProvider.autoDispose.family<Object?, HostRef>((ref, host) => const Stream.empty());
final connectionDiagnosticsProvider = Provider<Object?>((ref) => null);
