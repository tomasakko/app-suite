import 'package:flutter/widgets.dart';
import 'package:suite_tokens/suite_tokens.dart';

/// A small glowing dot that shows a state at a glance, e.g. connected or live
/// (spec: `specs/components/status-dot.md`). Pair it with text: colour alone
/// never carries the meaning.
class SuiteStatusDot extends StatelessWidget {
  const SuiteStatusDot({super.key, required this.color, this.size = Tokens.sizeDot});

  /// A semantic colour: `gain` for ok or live, `warning`, `textMuted` for off.
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          boxShadow: [BoxShadow(color: color, blurRadius: Tokens.blurDot)],
        ),
      ),
    );
  }
}
