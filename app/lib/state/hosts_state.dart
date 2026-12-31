import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/l10n.dart';

/// The only host available after remote connectivity was removed.
enum HostKind { local, computer }

class HostRef {
  const HostRef._(this.kind, this.id);
  static const local = HostRef._(HostKind.local, 'local');
  static const thisComputer = HostRef._(HostKind.computer, 'this');
  final HostKind kind;
  final String id;
  bool get isLocal => kind == HostKind.local;
  bool get isThisComputer => kind == HostKind.computer && id == 'this';
  String encode() => '{"kind":"${kind.name}","id":"$id"}';

  static HostRef decode(String? raw, [HostRef fallback = local]) {
    if (raw == thisComputer.encode()) return thisComputer;
    return fallback;
  }
  @override bool operator ==(Object other) => other is HostRef && other.id == id;
  @override int get hashCode => id.hashCode;
}

String hostLabel(HostKind kind, String? name) =>
    name ?? (kind == HostKind.computer ? appL10n.desktopThisComputer : appL10n.commonThisPhone);

final defaultHostProvider = Provider<HostRef>((ref) => HostRef.local);
class ActiveHostController extends Notifier<HostRef> {
  static const prefsKey = 'active_host';

  @override HostRef build() => ref.watch(defaultHostProvider);
  void select(HostRef host) { state = ref.read(defaultHostProvider); }
}
final activeHostProvider = NotifierProvider<ActiveHostController, HostRef>(ActiveHostController.new);

/// Stable ownership key for local conversation drafts and transcripts.
final hostViewOwnerProvider = Provider<String>((ref) {
  final host = ref.watch(activeHostProvider);
  return '${host.kind.name}.${host.id}';
});

/// Resolve a preference key for the selected host. Remote host retargeting was
/// removed from the fork, so the base key is already stable.
Future<String> hostViewKey(Ref ref, String Function(HostRef) baseKey) async => baseKey(ref.watch(activeHostProvider));
