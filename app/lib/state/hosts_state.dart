import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/l10n.dart';

/// The only host available after remote connectivity was removed.
enum HostKind { local, ssh, relay, computer }

class HostRef {
  const HostRef._(this.kind, this.id);
  static const local = HostRef._(HostKind.local, 'local');
  const HostRef.ssh(String id) : this._(HostKind.ssh, id);
  const HostRef.relay(String id, {String? name}) : this._(HostKind.relay, id);
  const HostRef.computer(String id) : this._(HostKind.computer, id);
  static const thisComputer = HostRef._(HostKind.computer, 'this');
  final HostKind kind;
  final String id;
  bool get isLocal => true;
  bool get isThisComputer => kind == HostKind.computer && id == 'this';
  String encode() => '{"kind":"local","id":"local"}';
  static HostRef decode(String? raw, [HostRef fallback = local]) => local;
  @override bool operator ==(Object other) => other is HostRef && other.id == id;
  @override int get hashCode => id.hashCode;
}

String hostLabel(HostKind kind, String? name) => appL10n.commonThisPhone;

class HostsState {
  const HostsState({this.loaded = true});
  final bool loaded;
  final Object? readError = null;
  final List<SavedHost> ssh = const [];
  SavedHost? sshById(String id) => ssh.where((h) => h.id == id).firstOrNull;
}
class SavedHost { const SavedHost(this.id, {this.name = '', this.hostKeyFingerprint}); final String id, name; final String? hostKeyFingerprint; }
class HostsController extends Notifier<HostsState> {
  @override HostsState build() => const HostsState();
}
final hostsProvider = NotifierProvider<HostsController, HostsState>(HostsController.new);
final defaultHostProvider = Provider<HostRef>((ref) => HostRef.local);
class ActiveHostController extends Notifier<HostRef> {
  @override HostRef build() => HostRef.local;
  void select(HostRef host) { state = HostRef.local; }
}
final activeHostProvider = NotifierProvider<ActiveHostController, HostRef>(ActiveHostController.new);
final remoteAutoConnectProvider = Provider<bool>((ref) => false);
final remoteCompactHistoryProvider = Provider<bool>((ref) => false);
final relayBackendProvider = Provider<Object?>((ref) => null);
final relayAccountProvider = Provider<Object?>((ref) => null);
