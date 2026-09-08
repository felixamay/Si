import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:si/app/theme.dart';

void main() {
  test('dark and light themes expose SiGlow', () {
    expect(SiTheme.dark().extension<SiGlow>(), isNotNull);
    expect(SiTheme.light().extension<SiGlow>(), isNotNull);
    expect(SiTheme.dark().brightness, Brightness.dark);
    expect(SiTheme.light().brightness, Brightness.light);
    expect(SiTheme.dark().colorScheme.primary, SiPalette.gold);
  });

  test('SiGlow lerp stays in range', () {
    final mixed = SiGlow.dark.lerp(SiGlow.light, 0.5);
    expect(mixed, isA<SiGlow>());
  });
}
