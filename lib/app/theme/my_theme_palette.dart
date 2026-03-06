import 'package:flutter/material.dart';

enum MyThemePalette { material, orange, lime, custom }

extension MyThemePaletteExtension on MyThemePalette {
  Color defaultSeedColor() {
    switch (this) {
      case MyThemePalette.material:
        return Colors.blue;

      case MyThemePalette.orange:
        return const Color(0xFFFF6F00);

      case MyThemePalette.lime:
        return const Color(0xFF7CB342);

      case MyThemePalette.custom:
        return Colors.blue;
    }
  }

  ColorScheme buildScheme(Brightness brightness) {
    return ColorScheme.fromSeed(
      seedColor: defaultSeedColor(),
      brightness: brightness,
    );
  }
}
