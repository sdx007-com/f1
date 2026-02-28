import 'package:flutter/material.dart';

import 'my_theme_typography.dart';

class MyTextThemeBuilder {

    static TextTheme build(

        MyThemeTypography typography,

        TextTheme base,
    ) {

        return typography.build(base);
    }
}