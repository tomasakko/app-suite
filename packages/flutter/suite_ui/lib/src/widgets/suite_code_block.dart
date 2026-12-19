import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:suite_tokens/suite_tokens.dart';

import '../theme/suite_colors.dart';

/// Selectable commands or code in a monospace box with a copy button
/// (spec: `specs/components/code-block.md`).
class SuiteCodeBlock extends StatelessWidget {
  const SuiteCodeBlock(this.code, {super.key, this.copyTooltip = 'Copy'});

  final String code;
  final String copyTooltip;

  @override
  Widget build(BuildContext context) {
    final colors = SuiteColors.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.field,
        border: Border.all(color: colors.fieldBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(Tokens.space5),
              child: SelectableText(
                code,
                style: TextStyle(
                  fontFamily: Tokens.fontFamilyMono,
                  fontSize: Tokens.fontSizeSm,
                  height: Tokens.fontLineHeightRelaxed,
                  color: colors.fieldText,
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: copyTooltip,
            icon: const Icon(Icons.copy, size: Tokens.sizeIconMd),
            onPressed: () => Clipboard.setData(ClipboardData(text: code)),
          ),
        ],
      ),
    );
  }
}
