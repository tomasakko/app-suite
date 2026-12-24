import 'dart:ui' show Tristate;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:suite_ui/suite_ui.dart';

Widget _app(String themeId, Widget child) => MaterialApp(
  theme: SuiteTheme.forId(themeId),
  home: Scaffold(body: Center(child: child)),
);

void main() {
  for (final id in suiteThemeIds) {
    group('in $id', () {
      testWidgets('SuiteSegmentedControl reports the tapped value', (tester) async {
        String? picked;
        await tester.pumpWidget(
          _app(
            id,
            SuiteSegmentedControl<String>(
              semanticLabel: 'Period',
              segments: const [
                SuiteSegment(value: 'd', label: '1D'),
                SuiteSegment(value: 'w', label: '1W', key: Key('week')),
              ],
              selected: 'd',
              onChanged: (v) => picked = v,
            ),
          ),
        );
        await tester.tap(find.byKey(const Key('week')));
        expect(picked, 'w');
        expect(tester.getSemantics(find.text('1D')).flagsCollection.isSelected, Tristate.isTrue);
      });

      testWidgets('SuiteSwitch flips and reads as a toggle', (tester) async {
        bool? changed;
        await tester.pumpWidget(
          _app(
            id,
            SuiteSwitch(value: false, onChanged: (v) => changed = v, semanticLabel: 'Alert'),
          ),
        );
        await tester.tap(find.byType(SuiteSwitch));
        expect(changed, isTrue);
        expect(
          tester.getSemantics(find.byType(SuiteSwitch)).flagsCollection.isToggled,
          Tristate.isFalse,
        );
      });

      testWidgets('SuiteChoiceChips reports the tapped value', (tester) async {
        int? picked;
        await tester.pumpWidget(
          _app(
            id,
            SuiteChoiceChips<int>(
              semanticLabel: 'Amount',
              choices: const [
                SuiteChoice(value: 25, label: '€25'),
                SuiteChoice(value: 50, label: '€50', tone: Color(0xFFF7931A)),
              ],
              selected: 25,
              onChanged: (v) => picked = v,
            ),
          ),
        );
        await tester.tap(find.text('€50'));
        expect(picked, 50);
        expect(tester.getSemantics(find.text('€25')).flagsCollection.isSelected, Tristate.isTrue);
      });

      testWidgets('SuiteMessagePanel shows text and its buttons', (tester) async {
        var tapped = 0;
        await tester.pumpWidget(
          _app(
            id,
            SuiteMessagePanel(
              icon: Icons.link,
              title: 'CONNECT',
              body: 'Add a key.',
              primaryLabel: 'Check again',
              onPrimary: () => tapped++,
              secondaryLabel: 'Later',
            ),
          ),
        );
        expect(find.text('Add a key.'), findsOneWidget);
        expect(find.text('Later'), findsOneWidget);
        await tester.tap(find.text('Check again'));
        expect(tapped, 1);
      });

      testWidgets('SuiteBadge, SuiteStatusDot and SuiteNotice render', (tester) async {
        await tester.pumpWidget(
          _app(
            id,
            const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SuiteBadge(
                  label: 'LIVE',
                  leading: SuiteStatusDot(color: Tokens.colorNeonMint),
                ),
                SuiteNotice(text: 'Prices are late'),
              ],
            ),
          ),
        );
        expect(find.text('LIVE'), findsOneWidget);
        expect(find.byType(SuiteStatusDot), findsOneWidget);
        expect(find.text('Prices are late'), findsOneWidget);
      });
    });
  }

  testWidgets('SuiteCodeBlock copies its code', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (
      call,
    ) async {
      if (call.method == 'Clipboard.setData') {
        copied = (call.arguments as Map)['text'] as String;
      }
      return null;
    });
    await tester.pumpWidget(
      _app('cyber', const SuiteCodeBlock('dotnet run', copyTooltip: 'Copy it')),
    );
    await tester.tap(find.byTooltip('Copy it'));
    expect(copied, 'dotnet run');
  });

  for (final id in suiteThemeIds) {
    testWidgets('SuiteIconButton in $id is labelled, tappable and shows its count', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(
          id,
          SuiteIconButton(icon: Icons.article, label: 'News', count: 12, onPressed: () => taps++),
        ),
      );
      await tester.tap(find.byTooltip('News'));
      expect(taps, 1);
      expect(find.text('9+'), findsOneWidget);
      expect(tester.getSize(find.byType(IconButton)), const Size.square(Tokens.sizeTouchTarget));
    });
  }

  Future<void> openSheet(
    WidgetTester tester,
    Size screen, {
    Widget content = const SuiteSheetHeader(title: 'BTC news', subtitle: '3 articles'),
  }) async {
    tester.view.physicalSize = screen;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: SuiteTheme.cyber(),
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showSuiteSheet<void>(context: context, builder: (_) => content),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('showSuiteSheet is a bottom sheet on phones and closes from its header', (
    tester,
  ) async {
    await openSheet(tester, const Size(390, 844));
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('3 articles'), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text('BTC news'), findsNothing);
  });

  testWidgets('showSuiteSheet keeps its content above the system navigation bar', (tester) async {
    const barHeight = 48.0;
    tester.view.padding = const FakeViewPadding(bottom: barHeight);
    tester.view.viewPadding = const FakeViewPadding(bottom: barHeight);
    await openSheet(tester, const Size(390, 844), content: const SizedBox.expand(key: Key('all')));
    expect(tester.getRect(find.byType(BottomSheet)).bottom, 844);
    expect(tester.getRect(find.byKey(const Key('all'))).bottom, 844 - barHeight);
  });

  testWidgets('showSuiteSheet is a side panel on the right on desktop', (tester) async {
    await openSheet(tester, const Size(1440, 900));
    expect(find.byType(BottomSheet), findsNothing);
    final panel = tester.getRect(
      find.ancestor(of: find.byType(SuiteSheetHeader), matching: find.byType(SizedBox)).first,
    );
    expect(panel.width, Tokens.sizeSidePanel);
    expect(panel.right, 1440);
  });
}
