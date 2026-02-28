import 'package:flutter/material.dart';

enum MyThemePalette {

    material,

    orange,
}

extension MyThemePaletteExtension on MyThemePalette {

    Color seedColor() {

        switch (this) {

            case MyThemePalette.material:
                return Colors.blue;

            case MyThemePalette.orange:
                return const Color(0xFFFF6F00);
        }
    }

    ColorScheme buildScheme(
        Brightness brightness,
    ) {

        return ColorScheme.fromSeed(

            seedColor: seedColor(),

            brightness: brightness,
        );
    }
}