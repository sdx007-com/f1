import 'package:flutter/material.dart';

enum MyThemeTypography {

    defaultMaterial,

    frenchTouch,
}

extension MyThemeTypographyExtension on MyThemeTypography {

    TextTheme build(
        TextTheme base,
    ) {

        switch (this) {

            case MyThemeTypography.defaultMaterial:
                return base;

            case MyThemeTypography.frenchTouch:

                return base.copyWith(

                    displayLarge: base.displayLarge?.copyWith(
                        fontFamily: 'Spectral',
                        fontWeight: FontWeight.w600,
                    ),

                    displayMedium: base.displayMedium?.copyWith(
                        fontFamily: 'Spectral',
                    ),

                    headlineLarge: base.headlineLarge?.copyWith(
                        fontFamily: 'Marianne',
                        fontWeight: FontWeight.w600,
                    ),

                    headlineMedium: base.headlineMedium?.copyWith(
                        fontFamily: 'Marianne',
                    ),

                    bodyLarge: base.bodyLarge?.copyWith(
                        fontFamily: 'SourceSansPro',
                    ),

                    bodyMedium: base.bodyMedium?.copyWith(
                        fontFamily: 'SourceSansPro',
                    ),

                    labelLarge: base.labelLarge?.copyWith(
                        fontFamily: 'SourceSansPro',
                    ),
                );
        }
    }
}