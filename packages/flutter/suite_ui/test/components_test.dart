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
}
