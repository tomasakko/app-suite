import 'package:material_ui/material_ui.dart';
import 'package:suite_tokens/suite_tokens.dart';

import '../theme/suite_colors.dart';
import '../theme/suite_style.dart';

/// A panel: the theme's surface colour and panel shape (spec: `specs/components/panel.md`).
///
/// Cyber: translucent with a hairline neon edge and clipped corners.
/// Rounded themes: solid surface with rounded corners.
class SuitePanel extends StatelessWidget {
  const SuitePanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(Tokens.space6),
    this.tint,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  /// Optional brand colour, e.g. a coin's: fills at 16% with a 55% edge.
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final colors = SuiteColors.of(context);
    final style = SuiteStyle.of(context);
    final tint = this.tint;
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: tint?.withValues(alpha: Tokens.opacityCoinTintFill) ?? colors.surface,
        shape: style.panelShape(
          side: tint == null
              ? style.panelEdge
              : BorderSide(color: tint.withValues(alpha: Tokens.opacityCoinTintEdge)),
        ),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}
