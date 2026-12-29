import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'hosts_state.dart';
final unifiedHostsProvider = Provider<List<HostRef>>((ref) => const [HostRef.local]);
