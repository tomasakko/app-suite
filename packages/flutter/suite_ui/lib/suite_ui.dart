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
export 'src/widgets/suite_panel.dart';
