import 'package:material_ui/material_ui.dart';
import 'package:suite_tokens/suite_tokens.dart';

import '../theme/suite_colors.dart';
import '../theme/suite_style.dart';
import 'cut_corner_border.dart';

/// A short label in a tinted shape, e.g. a sentiment ("POSITIVE") or "LIVE"
/// (spec: `specs/components/badge.md`).
class SuiteBadge extends StatelessWidget {
  const SuiteBadge({super.key, required this.label, this.color, this.leading});

  final String label;

  /// A semantic colour (`gain`, `loss`, `warning`, `accent`); defaults to accent.
  final Color? color;

  /// Optional small widget before the label, e.g. a [SuiteStatusDot].
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final colors = SuiteColors.of(context);
    final style = SuiteStyle.of(context);
    final tone = color ?? colors.accent;
    final edge = BorderSide(color: tone.withValues(alpha: Tokens.opacityCoinTintEdge));
    final leading = this.leading;
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: tone.withValues(alpha: Tokens.opacityCoinTintFill),
        shape: style.cutCorners
            ? CutCornerBorder(cut: Tokens.cutSm, side: edge)
            : StadiumBorder(side: edge),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Tokens.space4, vertical: Tokens.space1),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[leading, const SizedBox(width: Tokens.space3)],
            Text(
              label,
              style: TextStyle(
                fontFamily: style.fontText,
                fontSize: Tokens.fontSizeXs,
                fontWeight: Tokens.fontWeightBold,
                letterSpacing: Tokens.fontSizeXs * Tokens.fontLetterSpacingWide,
                color: tone,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
