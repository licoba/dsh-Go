import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'hosts_state.dart';
class AgentHostView { const AgentHostView(); }
final agentHostProvider = Provider.autoDispose.family<AgentHostView, HostRef>((ref, host) => const AgentHostView());
final agentHostPackageProvider = FutureProvider.autoDispose.family<Object?, HostRef>((ref, host) async => null);
