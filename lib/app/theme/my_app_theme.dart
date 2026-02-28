import 'package:flutter/material.dart';

import 'my_color_scheme_builder.dart';
import 'my_text_theme_builder.dart';
import 'my_theme_config.dart';

class MyAppTheme {

    static ThemeData build(

        MyThemeConfig config,

        Brightness brightness,
    ) {

        final scheme =
            MyColorSchemeBuilder.build(
                config.palette,
                brightness,
            );

        final baseText =
            Typography.material2021().black;

        final textTheme =
            MyTextThemeBuilder.build(
                config.typography,
                baseText,
            );

        return ThemeData(

            useMaterial3: true,

            brightness: brightness,

            colorScheme: scheme,

            textTheme: textTheme,
        );
    }
}