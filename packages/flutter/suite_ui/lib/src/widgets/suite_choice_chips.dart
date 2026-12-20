import 'package:material_ui/material_ui.dart';
import 'package:suite_tokens/suite_tokens.dart';

import '../theme/suite_colors.dart';
import '../theme/suite_style.dart';
import 'cut_corner_border.dart';

/// One option in [SuiteChoiceChips].
@immutable
class SuiteChoice<T> {
  const SuiteChoice({required this.value, required this.label, this.tone, this.key});

  final T value;
  final String label;

  /// Optional colour for this option's edge and selected fill, e.g. a coin's brand colour.
  final Color? tone;

  /// Optional key on the chip's tap target, for tests.
  final Key? key;
}

/// A wrapping row of options where one is picked, e.g. a coin or "€25 / €50 / €100"
/// (spec: `specs/components/choice-chips.md`). For two to four equal options in a bar,
/// use a segmented control instead.
class SuiteChoiceChips<T> extends StatelessWidget {
  const SuiteChoiceChips({
    super.key,
    required this.choices,
    required this.selected,
    required this.onChanged,
    this.semanticLabel,
  });

  final List<SuiteChoice<T>> choices;

  /// The picked value; null when nothing is picked yet.
  final T? selected;
  final ValueChanged<T> onChanged;

  /// What the choice is about, read before the options, e.g. "Coin".
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticLabel,
    container: true,
    child: Wrap(
      spacing: Tokens.space3,
      runSpacing: Tokens.space3,
      children: [
        for (final choice in choices)
          _Chip(
            choice: choice,
            isSelected: choice.value == selected,
            onTap: () => onChanged(choice.value),
          ),
      ],
    ),
  );
}

class _Chip<T> extends StatelessWidget {
  const _Chip({required this.choice, required this.isSelected, required this.onTap});

  final SuiteChoice<T> choice;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = SuiteColors.of(context);
    final style = SuiteStyle.of(context);
    final tone = choice.tone ?? colors.accent;
    final edge = BorderSide(
      color: isSelected
          ? tone
          : (choice.tone?.withValues(alpha: Tokens.opacityCoinTintEdge) ?? colors.fieldBorder),
      width: isSelected ? Tokens.borderStrong.width : Tokens.borderHairline.width,
    );
    return Semantics(
      button: true,
      selected: isSelected,
      child: Material(
        color: isSelected
            ? tone.withValues(alpha: Tokens.opacityCoinTintEdge)
            : colors.surfaceSolid,
        shape: style.cutCorners
            ? CutCornerBorder(cut: Tokens.cutSm, side: edge)
            : StadiumBorder(side: edge),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: choice.key,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: Tokens.sizeTouchTarget + Tokens.space3,
              minHeight: Tokens.sizeTouchTarget,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Tokens.space4),
              child: Center(
                widthFactor: 1,
                child: Text(
                  choice.label,
                  style: TextStyle(
                    fontFamily: style.fontText,
                    fontSize: Tokens.fontSizeMdPlus,
                    fontWeight: Tokens.fontWeightBold,
                    color: isSelected ? colors.text : colors.textSecondary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
