/// App suite components for Flutter apps.
///
/// ```dart
/// MaterialApp(
///   theme: SuiteTheme.cyber(),
///   builder: (context, child) => SuiteBackground(child: child!),
/// );
/// ```
///
/// Also exports `package:suite_tokens`, so one import gives the tokens too.
library;

export 'package:suite_tokens/suite_tokens.dart';

export 'src/theme/suite_colors.dart';
export 'src/theme/suite_style.dart';
export 'src/theme/suite_theme.dart';
export 'src/widgets/cut_corner_border.dart';
export 'src/widgets/suite_background.dart';
export 'src/widgets/suite_badge.dart';
export 'src/widgets/suite_choice_chips.dart';
export 'src/widgets/suite_code_block.dart';
export 'src/widgets/suite_icon_button.dart';
export 'src/widgets/suite_message_panel.dart';
export 'src/widgets/suite_notice.dart';
export 'src/widgets/suite_panel.dart';
export 'src/widgets/suite_segmented_control.dart';
export 'src/widgets/suite_sheet.dart';
export 'src/widgets/suite_status_dot.dart';
export 'src/widgets/suite_switch.dart';
