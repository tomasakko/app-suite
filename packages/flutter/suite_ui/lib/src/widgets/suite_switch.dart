import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:suite_tokens/suite_tokens.dart';

import '../theme/suite_colors.dart';
import '../theme/suite_style.dart';
import 'cut_corner_border.dart';

/// An on/off switch, e.g. an alert or "steady buying" (spec: `specs/components/switch.md`).
class SuiteSwitch extends StatelessWidget {
  const SuiteSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    required this.semanticLabel,
  });

  final bool value;

  /// Null disables the switch.
  final ValueChanged<bool>? onChanged;

  /// What the switch turns on, read with its state, e.g. "Alert SOL above €160".
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = SuiteColors.of(context);
    final style = SuiteStyle.of(context);
    final onChanged = this.onChanged;
    final enabled = onChanged != null;
    final edge = BorderSide(color: value ? colors.accent : colors.fieldBorder);
    final thumbShape = style.cutCorners
        ? const CutCornerBorder(cut: Tokens.cutSm / 2)
        : const CircleBorder();

    return Semantics(
      label: semanticLabel,
      toggled: value,
      enabled: enabled,
      child: Opacity(
        opacity: enabled ? 1 : Tokens.opacityDisabled,
        child: FocusableActionDetector(
          enabled: enabled,
          mouseCursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
          shortcuts: const {
            SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
            SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
          },
          actions: {
            ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (_) => onChanged?.call(!value),
            ),
          },
          child: GestureDetector(
            onTap: enabled ? () => onChanged(!value) : null,
            // Keep the 44 px touch target around the smaller track.
            child: SizedBox(
              width: Tokens.sizeTouchTarget + Tokens.space3,
              height: Tokens.sizeTouchTarget,
              child: Center(
                child: AnimatedContainer(
                  duration: Tokens.motionDurationFast,
                  width: Tokens.sizeSwitchWidth,
                  height: Tokens.sizeSwitchHeight,
                  padding: const EdgeInsets.all(
                    (Tokens.sizeSwitchHeight - Tokens.sizeSwitchThumb) / 2,
                  ),
                  decoration: ShapeDecoration(
                    color: value ? colors.highlight : colors.surfaceSolid,
                    shape: style.cutCorners
                        ? CutCornerBorder(cut: Tokens.cutSm, side: edge)
                        : StadiumBorder(side: edge),
                  ),
                  child: AnimatedAlign(
                    duration: Tokens.motionDurationFast,
                    alignment: value ? Alignment.centerRight : Alignment.centerLeft,
                    child: DecoratedBox(
                      decoration: ShapeDecoration(
                        color: value ? colors.accent : colors.textMuted,
                        shape: thumbShape,
                        shadows: value && style.cutCorners ? const [Tokens.shadowGlowAccent] : null,
                      ),
                      child: const SizedBox.square(dimension: Tokens.sizeSwitchThumb),
                    ),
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
