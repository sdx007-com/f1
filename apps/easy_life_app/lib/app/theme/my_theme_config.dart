import 'package:flutter/material.dart';

import 'my_theme_mode_setting.dart';
import 'my_theme_palette.dart';
import 'my_theme_typography.dart';

@immutable
class MyThemeConfig {
  const MyThemeConfig({
    this.mode = MyThemeModeSetting.system,
    this.palette = MyThemePalette.material,
    this.typography = MyThemeTypography.defaultMaterial,
    this.customPrimarySeedColor = Colors.blue,
    this.customSecondarySeedColor = Colors.teal,
    this.customTertiarySeedColor = Colors.deepPurple,
  });

  final MyThemeModeSetting mode;
  final MyThemePalette palette;
  final MyThemeTypography typography;
  final Color customPrimarySeedColor;
  final Color customSecondarySeedColor;
  final Color customTertiarySeedColor;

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
    Color? customPrimarySeedColor,
    Color? customSecondarySeedColor,
    Color? customTertiarySeedColor,
  }) {
    return MyThemeConfig(
      mode: mode ?? this.mode,
      palette: palette ?? this.palette,
      typography: typography ?? this.typography,
      customPrimarySeedColor:
          customPrimarySeedColor ?? this.customPrimarySeedColor,
      customSecondarySeedColor:
          customSecondarySeedColor ?? this.customSecondarySeedColor,
      customTertiarySeedColor:
          customTertiarySeedColor ?? this.customTertiarySeedColor,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is MyThemeConfig &&
            other.mode == mode &&
            other.palette == palette &&
            other.typography == typography &&
            other.customPrimarySeedColor.toARGB32() ==
                customPrimarySeedColor.toARGB32() &&
            other.customSecondarySeedColor.toARGB32() ==
                customSecondarySeedColor.toARGB32() &&
            other.customTertiarySeedColor.toARGB32() ==
                customTertiarySeedColor.toARGB32();
  }

  @override
  int get hashCode => Object.hash(
    mode,
    palette,
    typography,
    customPrimarySeedColor.toARGB32(),
    customSecondarySeedColor.toARGB32(),
    customTertiarySeedColor.toARGB32(),
  );
}
