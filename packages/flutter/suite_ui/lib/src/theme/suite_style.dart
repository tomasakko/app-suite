import 'package:material_ui/material_ui.dart';
import 'package:suite_tokens/suite_tokens.dart';

import '../widgets/cut_corner_border.dart';

/// How a theme shapes things, next to its [SuiteColors]: corners, the
/// background effect, heading fonts and glow. Shared widgets ask this
/// instead of hard-coding one app's look.
@immutable
class SuiteStyle extends ThemeExtension<SuiteStyle> {
  const SuiteStyle({
    required this.cutCorners,
    required this.lightRays,
    required this.fontHeading,
    required this.fontText,
    this.headingShadows = const [],
  });

  /// Cyber: clipped corners, light rays, Silkscreen headings with a neon glow,
  /// Chakra Petch for everything else (numbers included).
  static const cyber = SuiteStyle(
    cutCorners: true,
    lightRays: true,
    fontHeading: CyberTokens.fontHeading,
    fontText: CyberTokens.fontText,
    headingShadows: [Tokens.textShadowGlowAccent],
  );

  /// Grey, Bordeaux and Dark blue (Dragon These Dungeons): rounded panels and
  /// pill buttons on a flat background, Kiwi Maru everywhere.
  static const rounded = SuiteStyle(
    cutCorners: false,
    lightRays: false,
    fontHeading: GreyTokens.fontHeading,
    fontText: GreyTokens.fontText,
  );

  /// The style for a theme id (`grey`, `bordeaux`, `dark-blue`, `cyber`).
  static SuiteStyle forTheme(String id) => id == 'cyber' ? cyber : rounded;

  /// The style of the nearest [Theme]. Throws if the theme has no
  /// [SuiteStyle] extension, which is a setup bug.
  static SuiteStyle of(BuildContext context) => Theme.of(context).extension<SuiteStyle>()!;

  /// Top-right and bottom-left corners clipped (cyber) instead of rounded.
  final bool cutCorners;

  /// Paint the gradient with light rays behind screens ([SuiteBackground]).
  final bool lightRays;

  final String fontHeading;
  final String fontText;

  /// Glow behind headings; empty for no glow.
  final List<Shadow> headingShadows;

  /// The shape of panels, cards and sheets. [cut] overrides the corner cut
  /// in cyber (default `Tokens.cutLg`); rounded themes ignore it.
  OutlinedBorder panelShape({BorderSide side = BorderSide.none, double? cut}) => cutCorners
      ? CutCornerBorder(cut: cut ?? Tokens.cutLg, side: side)
      : RoundedRectangleBorder(borderRadius: BorderRadius.circular(Tokens.radiusPanel), side: side);

  /// The shape of buttons and other small controls.
  OutlinedBorder controlShape({BorderSide side = BorderSide.none}) =>
      cutCorners ? CutCornerBorder(cut: Tokens.cutMd, side: side) : StadiumBorder(side: side);

  /// The edge of a panel: a hairline in cyber, none in the rounded themes.
  BorderSide get panelEdge => cutCorners ? Tokens.borderHairline : BorderSide.none;

  @override
  SuiteStyle copyWith({
    bool? cutCorners,
    bool? lightRays,
    String? fontHeading,
    String? fontText,
    List<Shadow>? headingShadows,
  }) {
    return SuiteStyle(
      cutCorners: cutCorners ?? this.cutCorners,
      lightRays: lightRays ?? this.lightRays,
      fontHeading: fontHeading ?? this.fontHeading,
      fontText: fontText ?? this.fontText,
      headingShadows: headingShadows ?? this.headingShadows,
    );
  }

  @override
  SuiteStyle lerp(SuiteStyle? other, double t) => t < 0.5 || other == null ? this : other;
}
