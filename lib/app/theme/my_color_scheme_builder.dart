import 'package:flutter/material.dart';

import 'my_theme_palette.dart';

class MyColorSchemeBuilder {

    static ColorScheme build(

        MyThemePalette palette,

        Brightness brightness,
    ) {

        return palette.buildScheme(
            brightness,
        );
    }
}