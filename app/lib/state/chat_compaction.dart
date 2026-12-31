part of 'chat_state.dart';
class CompactNotice extends CommandNotice {
  CompactNotice(
    String requestId,
    String text, {
    super.done,
    super.success = false,
    this.commandId,
    this.neutral = false,
    this.action,
  }) : super(id: 'compact-$requestId', name: 'compact', text: text);

  /// Only when a terminal status explicitly identifies its durable command.
  final String? commandId;
  final bool neutral;
  final ({String label, void Function() invoke})? action;
}
