import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:easy_life/app/theme/my_theme_controller.dart';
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

        test('lightTheme and darkTheme are buildable', () {

            final controller = MyThemeController();

            final light = controller.lightTheme;
            final dark = controller.darkTheme;

            expect(light.useMaterial3, true);
            expect(dark.useMaterial3, true);

            expect(light.brightness, Brightness.light);
            expect(dark.brightness, Brightness.dark);
        });
    });
}