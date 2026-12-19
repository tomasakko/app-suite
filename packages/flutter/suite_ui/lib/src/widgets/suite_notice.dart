import 'package:material_ui/material_ui.dart';
import 'package:suite_tokens/suite_tokens.dart';

import '../theme/suite_colors.dart';

/// One line of icon plus text for a partial problem or a hint, e.g. "Prices
/// are unavailable right now" (spec: `specs/components/notice.md`).
class SuiteNotice extends StatelessWidget {
  const SuiteNotice({super.key, required this.text, this.icon = Icons.warning_amber, this.color});

  final String text;
  final IconData icon;

  /// Defaults to `warning`.
  final Color? color;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, size: Tokens.sizeIconSm, color: color ?? SuiteColors.of(context).warning),
      const SizedBox(width: Tokens.space3),
      Expanded(child: Text(text, style: Theme.of(context).textTheme.bodySmall)),
    ],
  );
}
