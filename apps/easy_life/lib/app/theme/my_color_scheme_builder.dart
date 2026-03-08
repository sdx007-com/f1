import 'package:flutter/material.dart';

import 'my_theme_config.dart';
import 'my_theme_palette.dart';

class MyColorSchemeBuilder {
  static ColorScheme build(MyThemeConfig config, Brightness brightness) {
    if (config.palette != MyThemePalette.custom) {
      return config.palette.buildScheme(brightness);
    }

    return _buildCustomScheme(config, brightness);
  }

  static ColorScheme _buildCustomScheme(
    MyThemeConfig config,
    Brightness brightness,
  ) {
    final primaryScheme = ColorScheme.fromSeed(
      seedColor: config.customPrimarySeedColor,
      brightness: brightness,
    );
    final secondaryScheme = ColorScheme.fromSeed(
      seedColor: config.customSecondarySeedColor,
      brightness: brightness,
    );
    final tertiaryScheme = ColorScheme.fromSeed(
      seedColor: config.customTertiarySeedColor,
      brightness: brightness,
    );

    return primaryScheme.copyWith(
      secondary: secondaryScheme.secondary,
      onSecondary: secondaryScheme.onSecondary,
      secondaryContainer: secondaryScheme.secondaryContainer,
      onSecondaryContainer: secondaryScheme.onSecondaryContainer,
      secondaryFixed: secondaryScheme.secondaryFixed,
      secondaryFixedDim: secondaryScheme.secondaryFixedDim,
      onSecondaryFixed: secondaryScheme.onSecondaryFixed,
      onSecondaryFixedVariant: secondaryScheme.onSecondaryFixedVariant,
      tertiary: tertiaryScheme.tertiary,
      onTertiary: tertiaryScheme.onTertiary,
      tertiaryContainer: tertiaryScheme.tertiaryContainer,
      onTertiaryContainer: tertiaryScheme.onTertiaryContainer,
      tertiaryFixed: tertiaryScheme.tertiaryFixed,
      tertiaryFixedDim: tertiaryScheme.tertiaryFixedDim,
      onTertiaryFixed: tertiaryScheme.onTertiaryFixed,
      onTertiaryFixedVariant: tertiaryScheme.onTertiaryFixedVariant,
    );
  }
}
