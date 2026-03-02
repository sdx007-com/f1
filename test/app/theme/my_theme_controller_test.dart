import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:easy_life/app/theme/my_theme_controller.dart';
import 'package:easy_life/app/theme/my_theme_mode_setting.dart';
import 'package:easy_life/app/theme/my_theme_palette.dart';

void main() {

    group('MyThemeController', () {

        test('setCustomSeedColor sets palette to custom and updates seed', () {

            final controller = MyThemeController();
            int notifyCount = 0;

            controller.addListener(() {
                notifyCount += 1;
            });

            const color = Color(0xFF123456);

            controller.setCustomSeedColor(color);

            expect(controller.config.palette, MyThemePalette.custom);
            expect(controller.config.customSeedColor, color);
            expect(notifyCount, 1);
        });

        test('setMode does not notify when value is unchanged', () {

            final controller = MyThemeController();
            int notifyCount = 0;

            controller.addListener(() {
                notifyCount += 1;
            });

            controller.setMode(MyThemeModeSetting.system);

            expect(notifyCount, 0);
        });

        test('lightTheme and darkTheme are buildable', () {

            final controller = MyThemeController();

            final light = controller.lightTheme;
            final dark = controller.darkTheme;

            expect(light.useMaterial3, true);
            expect(dark.useMaterial3, true);

            expect(light.brightness, Brightness.light);
            expect(dark.brightness, Brightness.dark);
        });

        test('themes are cached when config is unchanged', () {

            final controller = MyThemeController();

            final firstLight = controller.lightTheme;
            final secondLight = controller.lightTheme;

            final firstDark = controller.darkTheme;
            final secondDark = controller.darkTheme;

            expect(identical(firstLight, secondLight), true);
            expect(identical(firstDark, secondDark), true);

            controller.setPalette(MyThemePalette.orange);

            final thirdLight = controller.lightTheme;
            final thirdDark = controller.darkTheme;

            expect(identical(firstLight, thirdLight), false);
            expect(identical(firstDark, thirdDark), false);
        });
    });
}