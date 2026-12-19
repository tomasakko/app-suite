import 'package:material_ui/material_ui.dart';
import 'package:suite_tokens/suite_tokens.dart';

import '../theme/suite_colors.dart';
import '../theme/suite_style.dart';

/// A square icon-only button with a touch-sized target, e.g. "News" on a list
/// row or "Close" on a sheet (spec: `specs/components/icon-button.md`).
class SuiteIconButton extends StatelessWidget {
  const SuiteIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.count = 0,
  });

  final IconData icon;

  /// Read by screen readers and shown as the tooltip.
  final String label;

  /// Null disables the button.
  final VoidCallback? onPressed;

  /// Shown as a small counter in the corner when above zero, e.g. new articles.
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = SuiteColors.of(context);
    final style = SuiteStyle.of(context);
    return Tooltip(
      message: label,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          IconButton(
            onPressed: onPressed,
            icon: Icon(icon, size: Tokens.sizeIconLg),
            style: IconButton.styleFrom(
              fixedSize: const Size.square(Tokens.sizeTouchTarget),
              minimumSize: const Size.square(Tokens.sizeTouchTarget),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: colors.accent,
              backgroundColor: colors.surfaceSolid,
              disabledForegroundColor: colors.textMuted,
              shape: style.controlShape(
                side: style.cutCorners ? Tokens.borderStrong : BorderSide.none,
              ),
            ),
          ),
          if (count > 0)
            Positioned(
              top: Tokens.space1,
              right: Tokens.space1,
              child: ExcludeSemantics(child: _Counter(count: count)),
            ),
        ],
      ),
    );
  }
}

class _Counter extends StatelessWidget {
  const _Counter({required this.count});

  static const maxShown = 9;

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = SuiteColors.of(context);
    return Container(
      constraints: const BoxConstraints(minWidth: Tokens.sizeIconSm, minHeight: Tokens.sizeIconSm),
      padding: const EdgeInsets.symmetric(horizontal: Tokens.space1),
      alignment: Alignment.center,
      color: colors.accentAlt,
      child: Text(
        count > maxShown ? '$maxShown+' : '$count',
        style: TextStyle(
          fontFamily: SuiteStyle.of(context).fontText,
          fontSize: Tokens.fontSizeXs,
          fontWeight: Tokens.fontWeightBold,
          color: colors.onAccent,
        ),
      ),
    );
  }
}
