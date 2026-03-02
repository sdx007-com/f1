import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:easy_life/app/theme/my_color_scheme_builder.dart';
import 'package:easy_life/app/theme/my_theme_config.dart';
import 'package:easy_life/app/theme/my_theme_palette.dart';

void main() {

    group('MyColorSchemeBuilder', () {

        test('material palette generates scheme', () {

            const config = MyThemeConfig(
                palette: MyThemePalette.material,
            );

            final scheme = MyColorSchemeBuilder.build(
                config,
                Brightness.light,
            );

            expect(scheme.brightness, Brightness.light);
        });

        test('orange palette generates scheme', () {

            const config = MyThemeConfig(
                palette: MyThemePalette.orange,
            );

            final scheme = MyColorSchemeBuilder.build(
                config,
                Brightness.dark,
            );

            expect(scheme.brightness, Brightness.dark);
        });

        test('custom palette uses customSeedColor', () {

            const customSeed = Color(0xFF4CAF50);

            const config = MyThemeConfig(
                palette: MyThemePalette.custom,
                customSeedColor: customSeed,
            );

            final scheme = MyColorSchemeBuilder.build(
                config,
                Brightness.light,
            );

            final expected = ColorScheme.fromSeed(
                seedColor: customSeed,
                brightness: Brightness.light,
            );

            expect(scheme.brightness, Brightness.light);
            expect(scheme.primary, expected.primary);
            expect(scheme.secondary, expected.secondary);
        });
    });
}