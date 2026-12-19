import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:suite_ui/suite_ui.dart';

Widget _app(ThemeData theme, Widget child) => MaterialApp(
  theme: theme,
  home: SuiteBackground(child: Center(child: child)),
);

void main() {
  group('SuiteTheme', () {
    for (final id in suiteThemeIds) {
      test('$id carries its colours and style', () {
        final theme = SuiteTheme.forId(id);
        expect(theme.extension<SuiteColors>(), SuiteColors.byId[id]);
        expect(theme.extension<SuiteStyle>(), SuiteStyle.forTheme(id));
      });
    }

    test('cyber uses cut corners and its fonts, the rest rounded corners and Kiwi Maru', () {
      expect(SuiteTheme.cyber().cardTheme.shape, isA<CutCornerBorder>());
      expect(SuiteTheme.cyber().textTheme.bodyMedium?.fontFamily, 'Chakra Petch');
      expect(SuiteTheme.cyber().textTheme.headlineSmall?.fontFamily, 'Silkscreen');
      expect(SuiteTheme.grey().cardTheme.shape, isA<RoundedRectangleBorder>());
      expect(SuiteTheme.grey().textTheme.headlineSmall?.fontFamily, 'Kiwi Maru');
    });

    test('unknown ids fall back to grey', () {
      expect(SuiteTheme.forId('nope').extension<SuiteColors>(), SuiteColors.grey);
    });
  });

  group('SuiteColors', () {
    test('lerp goes from one theme to the other', () {
      expect(SuiteColors.grey.lerp(SuiteColors.cyber, 1).accent, SuiteColors.cyber.accent);
      expect(SuiteColors.grey.lerp(SuiteColors.cyber, 0).accent, SuiteColors.grey.accent);
    });
  });

  group('SuitePanel', () {
    for (final id in suiteThemeIds) {
      testWidgets('renders in $id', (tester) async {
        await tester.pumpWidget(_app(SuiteTheme.forId(id), const SuitePanel(child: Text('Hi'))));
        expect(find.text('Hi'), findsOneWidget);
        final box = tester.widget<DecoratedBox>(
          find.descendant(of: find.byType(SuitePanel), matching: find.byType(DecoratedBox)),
        );
        final shape = (box.decoration as ShapeDecoration).shape;
        expect(shape, id == 'cyber' ? isA<CutCornerBorder>() : isA<RoundedRectangleBorder>());
      });
    }

    testWidgets('a tint fills the panel in that colour', (tester) async {
      const btc = Tokens.colorCoinBtc;
      await tester.pumpWidget(
        _app(SuiteTheme.cyber(), const SuitePanel(tint: btc, child: Text('BTC'))),
      );
      final box = tester.widget<DecoratedBox>(
        find.descendant(of: find.byType(SuitePanel), matching: find.byType(DecoratedBox)),
      );
      expect(
        (box.decoration as ShapeDecoration).color,
        btc.withValues(alpha: Tokens.opacityCoinTintFill),
      );
    });
  });

  test('panelShape takes a smaller cut in cyber only', () {
    expect((SuiteStyle.cyber.panelShape(cut: Tokens.cutMd) as CutCornerBorder).cut, Tokens.cutMd);
    expect(SuiteStyle.rounded.panelShape(cut: Tokens.cutMd), isA<RoundedRectangleBorder>());
  });

  group('SuiteBackground', () {
    testWidgets('paints light rays only in cyber', (tester) async {
      await tester.pumpWidget(_app(SuiteTheme.cyber(), const SizedBox()));
      expect(
        find.descendant(of: find.byType(SuiteBackground), matching: find.byType(CustomPaint)),
        findsOneWidget,
      );

      await tester.pumpWidget(_app(SuiteTheme.grey(), const SizedBox()));
      await tester.pumpAndSettle(); // MaterialApp animates theme changes
      expect(
        find.descendant(of: find.byType(SuiteBackground), matching: find.byType(CustomPaint)),
        findsNothing,
      );
    });
  });

  group('CutCornerBorder', () {
    test('clips the top-right and bottom-left corners only', () {
      const rect = Rect.fromLTWH(0, 0, 100, 50);
      final path = const CutCornerBorder(cut: 10).getOuterPath(rect);
      expect(path.contains(const Offset(1, 1)), isTrue); // top-left kept
      expect(path.contains(const Offset(99, 1)), isFalse); // top-right cut
      expect(path.contains(const Offset(1, 49)), isFalse); // bottom-left cut
      expect(path.contains(const Offset(99, 49)), isTrue); // bottom-right kept
    });
  });
}
