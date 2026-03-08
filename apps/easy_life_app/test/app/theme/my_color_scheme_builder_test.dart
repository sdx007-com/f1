import 'package:easy_life/app/theme/my_color_scheme_builder.dart';
import 'package:easy_life/app/theme/my_theme_config.dart';
import 'package:easy_life/app/theme/my_theme_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MyColorSchemeBuilder', () {
    test('material palette generates scheme', () {
      const config = MyThemeConfig();

      final scheme = MyColorSchemeBuilder.build(config, Brightness.light);

      expect(scheme.brightness, Brightness.light);
    });

    test('orange palette generates scheme', () {
      const config = MyThemeConfig(palette: MyThemePalette.orange);

      final scheme = MyColorSchemeBuilder.build(config, Brightness.dark);

      expect(scheme.brightness, Brightness.dark);
    });

    test('custom palette composes primary secondary and tertiary families', () {
      const primarySeed = Color(0xFF4CAF50);
      const secondarySeed = Color(0xFF2196F3);
      const tertiarySeed = Color(0xFFFF9800);

      const config = MyThemeConfig(
        palette: MyThemePalette.custom,
        customPrimarySeedColor: primarySeed,
        customSecondarySeedColor: secondarySeed,
        customTertiarySeedColor: tertiarySeed,
      );

      final scheme = MyColorSchemeBuilder.build(config, Brightness.light);

      final expectedPrimary = ColorScheme.fromSeed(seedColor: primarySeed);
      final expectedSecondary = ColorScheme.fromSeed(seedColor: secondarySeed);
      final expectedTertiary = ColorScheme.fromSeed(seedColor: tertiarySeed);

      expect(scheme.brightness, Brightness.light);
      expect(scheme.primary, expectedPrimary.primary);
      expect(scheme.secondary, expectedSecondary.secondary);
      expect(scheme.tertiary, expectedTertiary.tertiary);
    });
  });
}
