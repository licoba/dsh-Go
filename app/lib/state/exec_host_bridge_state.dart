import 'package:flutter_riverpod/flutter_riverpod.dart';


/// Per saved SSH id, for the execution-host sheet. This backend follows only
/// the phone's engine; selecting a remote DSH Host cannot receive these hosts.
final execHostBridgeStatusProvider =
    NotifierProvider<ExecHostBridgeController, Map<String, Object?>>(ExecHostBridgeController.new);

class ExecHostBridgeController extends Notifier<Map<String, Object?>> {
  @override
  Map<String, Object?> build() {
    return const {};
  }
}
