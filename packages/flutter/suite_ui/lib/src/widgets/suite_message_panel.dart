import 'package:material_ui/material_ui.dart';
import 'package:suite_tokens/suite_tokens.dart';

import '../theme/suite_colors.dart';
import 'suite_panel.dart';

/// A panel with an icon, a heading, a short text and up to two buttons, for
/// empty, setup and error states (spec: `specs/components/message-panel.md`).
class SuiteMessagePanel extends StatelessWidget {
  const SuiteMessagePanel({
    super.key,
    required this.title,
    required this.body,
    this.icon,
    this.iconColor,
    this.children = const [],
    this.primaryLabel,
    this.onPrimary,
    this.secondaryLabel,
    this.onSecondary,
  });

  final String title;
  final String body;
  final IconData? icon;

  /// Defaults to the accent colour; use `warning` or `error` for problems.
  final Color? iconColor;

  /// Extra content between the text and the buttons.
  final List<Widget> children;
  final String? primaryLabel;
  final VoidCallback? onPrimary;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    final colors = SuiteColors.of(context);
    final text = Theme.of(context).textTheme;
    final primaryLabel = this.primaryLabel;
    final secondaryLabel = this.secondaryLabel;
    return SuitePanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: iconColor ?? colors.accent, size: Tokens.sizeIconLg),
                const SizedBox(width: Tokens.space4),
              ],
              Expanded(
                child: Text(
                  title,
                  style: text.headlineSmall?.copyWith(
                    fontSize: Tokens.fontSizeLg,
                    color: colors.accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: Tokens.space4),
          Text(
            body,
            style: text.bodyMedium?.copyWith(
              color: colors.textSecondary,
              height: Tokens.fontLineHeightRelaxed,
            ),
          ),
          ...children,
          if (primaryLabel != null || secondaryLabel != null) ...[
            const SizedBox(height: Tokens.space6),
            Wrap(
              spacing: Tokens.space4,
              runSpacing: Tokens.space4,
              children: [
                if (primaryLabel != null)
                  FilledButton(onPressed: onPrimary, child: Text(primaryLabel)),
                if (secondaryLabel != null)
                  OutlinedButton(onPressed: onSecondary, child: Text(secondaryLabel)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
