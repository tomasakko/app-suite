import 'package:material_ui/material_ui.dart';
import 'package:suite_tokens/suite_tokens.dart';

import '../theme/suite_colors.dart';
import '../theme/suite_style.dart';
import 'cut_corner_border.dart';

/// One choice in a [SuiteSegmentedControl].
@immutable
class SuiteSegment<T> {
  const SuiteSegment({required this.value, required this.label, this.key});

  final T value;
  final String label;

  /// Optional key on the segment's tap target, for tests.
  final Key? key;
}

/// A row of mutually exclusive choices, e.g. 1D / 1W / 1Y
/// (spec: `specs/components/segmented-control.md`).
class SuiteSegmentedControl<T> extends StatelessWidget {
  const SuiteSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
    this.semanticLabel,
  });

  final List<SuiteSegment<T>> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  /// What the choice is about, read before the segments, e.g. "Period".
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = SuiteColors.of(context);
    final style = SuiteStyle.of(context);
    return Semantics(
      label: semanticLabel,
      container: true,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: colors.surface,
          shape: style.controlShape(side: style.panelEdge),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Tokens.space2),
          child: Row(
            children: [
              for (final (i, segment) in segments.indexed) ...[
                if (i > 0) const SizedBox(width: Tokens.space2),
                Expanded(
                  child: _Segment(
                    segment: segment,
                    isSelected: segment.value == selected,
                    onTap: () => onChanged(segment.value),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Segment<T> extends StatelessWidget {
  const _Segment({required this.segment, required this.isSelected, required this.onTap});

  final SuiteSegment<T> segment;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = SuiteColors.of(context);
    final style = SuiteStyle.of(context);
    return Semantics(
      button: true,
      selected: isSelected,
      child: Material(
        color: isSelected ? colors.accent : Colors.transparent,
        shape: style.cutCorners ? const CutCornerBorder(cut: Tokens.cutSm) : const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: segment.key,
          onTap: onTap,
          child: SizedBox(
            height: Tokens.sizeSearchHeight,
            child: Center(
              child: Text(
                segment.label,
                style: TextStyle(
                  fontFamily: style.fontText,
                  fontSize: Tokens.fontSizeMdPlus,
                  fontWeight: Tokens.fontWeightBold,
                  letterSpacing: Tokens.fontSizeMdPlus * Tokens.fontLetterSpacingWide,
                  color: isSelected ? colors.onAccent : colors.textMuted,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
