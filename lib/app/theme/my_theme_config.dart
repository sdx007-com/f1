import 'package:flutter/material.dart';

import 'my_theme_mode_setting.dart';
import 'my_theme_palette.dart';
import 'my_theme_typography.dart';

class MyThemeConfig {

    final MyThemeModeSetting mode;

    final MyThemePalette palette;

    final MyThemeTypography typography;

    const MyThemeConfig({

        this.mode = MyThemeModeSetting.system,

        this.palette = MyThemePalette.material,

        this.typography = MyThemeTypography.defaultMaterial,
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
    }) {

        return MyThemeConfig(

            mode: mode ?? this.mode,

            palette: palette ?? this.palette,

            typography: typography ?? this.typography,
        );
    }
}