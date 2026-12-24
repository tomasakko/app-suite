import 'package:material_ui/material_ui.dart';
import 'package:suite_tokens/suite_tokens.dart';

import '../theme/suite_colors.dart';
import '../theme/suite_style.dart';
import 'suite_icon_button.dart';

/// Phones keep a strip of the screen above the sheet visible, so it reads as a sheet.
const _phoneMaxHeight = 0.9;

/// Opens [builder] as a bottom sheet on phones and as a side panel on the
/// right from `breakpoint.desktop` up (spec: `specs/components/sheet.md`).
/// Put a [SuiteSheetHeader] at the top of the content.
Future<T?> showSuiteSheet<T>({required BuildContext context, required WidgetBuilder builder}) {
  final colors = SuiteColors.of(context);
  final style = SuiteStyle.of(context);
  final edge = style.cutCorners ? Tokens.borderStrong : BorderSide.none;

  if (MediaQuery.sizeOf(context).width < Tokens.breakpointDesktop) {
    return showModalBottomSheet<T>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: colors.surfaceSolid,
      barrierColor: colors.scrim,
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * _phoneMaxHeight),
      shape: style.panelShape(side: edge),
      // useSafeArea leaves the bottom out, where Android's navigation buttons are.
      builder: (context) => SafeArea(top: false, child: builder(context)),
    );
  }

  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: colors.scrim,
    transitionDuration: Tokens.motionDurationStandard,
    pageBuilder: (context, _, _) => Align(
      alignment: Alignment.centerRight,
      child: SizedBox(
        width: Tokens.sizeSidePanel,
        height: double.infinity,
        child: Material(
          color: colors.surfaceSolid,
          shape: Border(left: edge),
          // No drag handle here, so the header gets the room above it instead.
          child: SafeArea(
            left: false,
            child: Padding(
              padding: const EdgeInsets.only(top: Tokens.space6),
              child: builder(context),
            ),
          ),
        ),
      ),
    ),
    transitionBuilder: (context, animation, _, child) => SlideTransition(
      position: Tween(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Tokens.motionEasingStandard)),
      child: child,
    ),
  );
}

/// The top row of a sheet: an optional leading widget, the title (heading
/// font) with an optional subtitle, and a close button.
class SuiteSheetHeader extends StatelessWidget {
  const SuiteSheetHeader({super.key, required this.title, this.subtitle, this.leading});

  final String title;
  final String? subtitle;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final leading = this.leading;
    final subtitle = this.subtitle;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        Tokens.space55,
        Tokens.space4,
        Tokens.space55,
        Tokens.space5,
      ),
      child: Row(
        children: [
          if (leading != null) ...[leading, const SizedBox(width: Tokens.space5)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: text.headlineSmall?.copyWith(color: SuiteColors.of(context).accent),
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: Tokens.space1),
                  Text(subtitle, style: text.bodySmall),
                ],
              ],
            ),
          ),
          const SizedBox(width: Tokens.space4),
          SuiteIconButton(
            icon: Icons.close,
            label: MaterialLocalizations.of(context).closeButtonLabel,
            onPressed: () => Navigator.maybePop(context),
          ),
        ],
      ),
    );
  }
}
