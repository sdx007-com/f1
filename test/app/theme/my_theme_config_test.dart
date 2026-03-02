import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:easy_life/app/theme/my_theme_config.dart';
import 'package:easy_life/app/theme/my_theme_mode_setting.dart';
import 'package:easy_life/app/theme/my_theme_palette.dart';
import 'package:easy_life/app/theme/my_theme_typography.dart';

void main() {

    group('MyThemeConfig', () {

        test('default configuration', () {

            const config = MyThemeConfig();

            expect(config.mode, MyThemeModeSetting.system);
            expect(config.palette, MyThemePalette.material);
            expect(config.typography, MyThemeTypography.defaultMaterial);
            expect(config.themeMode, ThemeMode.system);
        });

        test('copyWith changes palette', () {

            const config = MyThemeConfig();

            final updated = config.copyWith(
                palette: MyThemePalette.orange,
            );

            expect(updated.palette, MyThemePalette.orange);
            expect(config.palette, MyThemePalette.material);
        });

        test('themeMode conversion', () {

            const config = MyThemeConfig(
                mode: MyThemeModeSetting.dark,
            );

            expect(config.themeMode, ThemeMode.dark);
        });

        test('value equality compares fields', () {

            final a = MyThemeConfig(
                mode: MyThemeModeSetting.light,
                palette: MyThemePalette.lime,
                typography: MyThemeTypography.frenchTouch,
                customSeedColor: const Color(0xFF123456),
            );

            final b = MyThemeConfig(
                mode: MyThemeModeSetting.light,
                palette: MyThemePalette.lime,
                typography: MyThemeTypography.frenchTouch,
                customSeedColor: const Color(0xFF123456),
            );

            final c = MyThemeConfig(
                mode: MyThemeModeSetting.dark,
                palette: MyThemePalette.lime,
                typography: MyThemeTypography.frenchTouch,
                customSeedColor: const Color(0xFF123456),
            );

            expect(a, b);
            expect(a.hashCode, b.hashCode);
            expect(a == c, false);
        });
    });
}