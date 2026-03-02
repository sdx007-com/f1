import 'package:flutter/material.dart';

import 'my_theme_mode_setting.dart';
import 'my_theme_palette.dart';
import 'my_theme_typography.dart';

@immutable
class MyThemeConfig {

    final MyThemeModeSetting mode;
    final MyThemePalette palette;
    final MyThemeTypography typography;
    final Color customSeedColor;

    const MyThemeConfig({

        this.mode = MyThemeModeSetting.system,
        this.palette = MyThemePalette.material,
        this.typography = MyThemeTypography.defaultMaterial,
        this.customSeedColor = Colors.blue,
    });

    ThemeMode get themeMode {

        switch (mode) {

            case MyThemeModeSetting.system:
                return ThemeMode.system;

            case MyThemeModeSetting.light:
                return ThemeMode.light;

            case MyThemeModeSetting.dark:
                return ThemeMode.dark;
        }
    }

    MyThemeConfig copyWith({

        MyThemeModeSetting? mode,
        MyThemePalette? palette,
        MyThemeTypography? typography,
        Color? customSeedColor,
    }) {

        return MyThemeConfig(
            mode: mode ?? this.mode,
            palette: palette ?? this.palette,
            typography: typography ?? this.typography,
            customSeedColor: customSeedColor ?? this.customSeedColor,
        );
    }

    @override
    bool operator ==(Object other) {

        return identical(this, other)
            || other is MyThemeConfig
                && other.mode == mode
                && other.palette == palette
                && other.typography == typography
                && other.customSeedColor.value == customSeedColor.value;
    }

    @override
    int get hashCode => Object.hash(
        mode,
        palette,
        typography,
        customSeedColor.value,
    );
}