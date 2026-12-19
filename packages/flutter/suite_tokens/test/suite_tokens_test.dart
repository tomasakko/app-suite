import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suite_tokens/suite_tokens.dart';

void main() {
  test('every theme is listed', () {
    expect(suiteThemeIds, ['grey', 'bordeaux', 'dark-blue', 'cyber']);
  });

  test('cyber keeps the approved Crippled Toe colours', () {
    expect(CyberTokens.colorAccent, const Color(0xFF00E5FF));
    expect(CyberTokens.colorGain, const Color(0xFF3DFFA8));
    expect(CyberTokens.colorLoss, const Color(0xFFFF5C8A));
    expect(CyberTokens.fontHeading, 'Silkscreen');
    expect(CyberTokens.fontText, 'Chakra Petch');
  });

  test('grey keeps the Dragon These Dungeons colours', () {
    expect(GreyTokens.colorBg, const Color(0xFF2D2D2D));
    expect(GreyTokens.colorSurface, const Color(0xFF626262));
    expect(GreyTokens.fontText, 'Kiwi Maru');
  });
}
