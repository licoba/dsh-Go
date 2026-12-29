part of 'chat_state.dart';
class CompactNotice extends CommandNotice {
  CompactNotice(String requestId, String text, {super.done, super.success = false, this.neutral = false, this.action}) : super(id: 'compact-$requestId', name: 'compact', text: text);
  final bool neutral;
  final ({String label, void Function() invoke})? action;
}
