import 'package:material_ui/material_ui.dart';

import 'package:suite_tokens/suite_tokens.dart';

import 'suite_colors.dart';
import 'suite_style.dart';

/// Builds a Material [ThemeData] for a suite theme, with [SuiteColors] and
/// [SuiteStyle] attached as theme extensions.
///
/// Fonts are not bundled here: the app bundles the families its theme uses
/// (cyber: Silkscreen + Chakra Petch; the others: Kiwi Maru) under those
/// exact family names.
abstract final class SuiteTheme {
  static ThemeData cyber() => build(SuiteColors.cyber, SuiteStyle.cyber);
  static ThemeData grey() => build(SuiteColors.grey, SuiteStyle.rounded);
  static ThemeData bordeaux() => build(SuiteColors.bordeaux, SuiteStyle.rounded);
  static ThemeData darkBlue() => build(SuiteColors.darkBlue, SuiteStyle.rounded);

  /// The theme for an id (`grey`, `bordeaux`, `dark-blue`, `cyber`); unknown ids get grey.
  static ThemeData forId(String id) =>
      build(SuiteColors.byId[id] ?? SuiteColors.grey, SuiteStyle.forTheme(id));

  static ThemeData build(SuiteColors c, SuiteStyle s) {
    final scheme = ColorScheme.dark(
      primary: c.accent,
      onPrimary: c.onAccent,
      secondary: c.accentAlt,
      onSecondary: c.onAccent,
      error: c.error,
      onError: c.onAccent,
      surface: c.surfaceSolid,
      onSurface: c.text,
      onSurfaceVariant: c.textSecondary,
      outline: c.fieldBorder,
      outlineVariant: c.track,
      scrim: c.scrim,
    );

    TextStyle body(double size, [FontWeight weight = Tokens.fontWeightRegular]) =>
        TextStyle(fontFamily: s.fontText, fontSize: size, fontWeight: weight, color: c.text);
    TextStyle display(double size) => TextStyle(
      fontFamily: s.fontHeading,
      fontSize: size,
      letterSpacing: s.cutCorners ? size * Tokens.fontLetterSpacingNormal : null,
      color: c.text,
      shadows: s.headingShadows,
    );

    final textTheme = TextTheme(
      displayLarge: display(Tokens.fontSizeDisplay),
      displayMedium: display(Tokens.fontSizeHero),
      displaySmall: display(Tokens.fontSize2xl),
      headlineLarge: display(Tokens.fontSize2xl),
      headlineMedium: display(Tokens.fontSizeXlPlus),
      headlineSmall: display(Tokens.fontSizeXl),
      titleLarge: body(Tokens.fontSizeLg, Tokens.fontWeightSemibold),
      titleMedium: body(Tokens.fontSizeBody, Tokens.fontWeightSemibold),
      titleSmall: body(Tokens.fontSizeBase, Tokens.fontWeightSemibold),
      bodyLarge: body(Tokens.fontSizeBody),
      bodyMedium: body(Tokens.fontSizeBase),
      bodySmall: body(Tokens.fontSizeSm).copyWith(color: c.textMuted),
      labelLarge: body(Tokens.fontSizeMdPlus, Tokens.fontWeightSemibold),
      labelMedium: body(Tokens.fontSizeSm, Tokens.fontWeightMedium),
      labelSmall: body(Tokens.fontSizeXs, Tokens.fontWeightMedium).copyWith(
        letterSpacing: Tokens.fontSizeXs * Tokens.fontLetterSpacingWider,
        color: c.textMuted,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      // SuiteBackground paints the screen background (gradient + rays in cyber).
      scaffoldBackgroundColor: Colors.transparent,
      canvasColor: c.bg,
      fontFamily: s.fontText,
      textTheme: textTheme,
      extensions: [c, s],
      dividerTheme: DividerThemeData(color: c.track, thickness: 1, space: 1),
      cardTheme: CardThemeData(
        color: c.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: s.panelShape(side: s.panelEdge),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        dragHandleColor: c.accent,
        dragHandleSize: const Size(Tokens.sizeHandleWidth, Tokens.sizeHandleHeight),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.accent,
          foregroundColor: c.onAccent,
          minimumSize: const Size.fromHeight(Tokens.sizeButtonHeight),
          shape: s.controlShape(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.accent,
          minimumSize: const Size.fromHeight(Tokens.sizeButtonHeight),
          shape: s.controlShape(),
          side: s.cutCorners ? Tokens.borderStrong : BorderSide(color: c.accent),
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.field,
        hintStyle: TextStyle(color: c.placeholder),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Tokens.radiusMd),
          borderSide: BorderSide(color: c.fieldBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Tokens.radiusMd),
          borderSide: BorderSide(color: c.focus),
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: c.accent,
        inactiveTrackColor: c.track,
        thumbColor: c.accent,
        overlayColor: c.highlight,
        valueIndicatorColor: c.surfaceSolid,
        valueIndicatorTextStyle: textTheme.labelMedium,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.accent,
        linearTrackColor: c.track,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.nav,
        indicatorColor: c.highlight,
        height: 64,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => body(
            Tokens.fontSizeXs,
            Tokens.fontWeightMedium,
          ).copyWith(color: states.contains(WidgetState.selected) ? c.accent : c.textMuted),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) =>
              IconThemeData(color: states.contains(WidgetState.selected) ? c.accent : c.textMuted),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: c.nav,
        indicatorColor: c.highlight,
        selectedIconTheme: IconThemeData(color: c.accent),
        unselectedIconTheme: IconThemeData(color: c.textMuted),
        selectedLabelTextStyle: body(
          Tokens.fontSizeMd,
          Tokens.fontWeightSemibold,
        ).copyWith(color: c.accent),
        unselectedLabelTextStyle: body(Tokens.fontSizeMd).copyWith(color: c.textMuted),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: c.text,
        titleTextStyle: textTheme.headlineSmall,
      ),
      focusColor: c.highlight,
    );
  }
}
