import 'package:flutter/material.dart';
import '../../l10n/l10n.dart';
import '../theme/theme.dart';

class RendererGone extends StatelessWidget {
  const RendererGone({super.key, required this.label, required this.onReopen});
  final String label;
  final VoidCallback onReopen;
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium?.copyWith(color: DshColors.of(context).textTertiary);
    return Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
      Text(label, style: style), Text(' · ', style: style),
      TextButton(onPressed: onReopen, child: Text(context.l10n.webReopen)),
    ]));
  }
}
