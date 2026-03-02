import 'package:flutter/material.dart';

import 'my_theme_config.dart';
import 'my_theme_palette.dart';

class MyColorSchemeBuilder {

    static ColorScheme build(
        MyThemeConfig config,
        Brightness brightness,
    ) {

        return config.palette.buildScheme(
            brightness,
            customSeedColor: config.customSeedColor,
        );
    }
}