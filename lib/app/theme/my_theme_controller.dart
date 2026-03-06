import 'package:flutter/material.dart';

import 'my_app_theme.dart';
import 'my_theme_config.dart';
import 'my_theme_mode_setting.dart';
import 'my_theme_palette.dart';
import 'my_theme_typography.dart';

class MyThemeController extends ChangeNotifier {
  MyThemeConfig _config = const MyThemeConfig();

  ThemeData? _cachedLightTheme;
  ThemeData? _cachedDarkTheme;

  MyThemeConfig? _cachedLightConfig;
  MyThemeConfig? _cachedDarkConfig;

  MyThemeConfig get config => _config;

  void setMode(MyThemeModeSetting mode) {
    final next = _config.copyWith(mode: mode);

    if (next == _config) {
      return;
    }

    _config = next;
    notifyListeners();
  }

  void setPalette(MyThemePalette palette) {
    final next = _config.copyWith(palette: palette);

    if (next == _config) {
      return;
    }

    _config = next;
    notifyListeners();
  }

  void setTypography(MyThemeTypography typography) {
    final next = _config.copyWith(typography: typography);

    if (next == _config) {
      return;
    }

    _config = next;
    notifyListeners();
  }

  void setCustomPrimarySeedColor(Color color) {
    final next = _config.copyWith(
      palette: MyThemePalette.custom,
      customPrimarySeedColor: color,
    );

    if (next == _config) {
      return;
    }

    _config = next;
    notifyListeners();
  }

  void setCustomSecondarySeedColor(Color color) {
    final next = _config.copyWith(
      palette: MyThemePalette.custom,
      customSecondarySeedColor: color,
    );

    if (next == _config) {
      return;
    }

    _config = next;
    notifyListeners();
  }

  void setCustomTertiarySeedColor(Color color) {
    final next = _config.copyWith(
      palette: MyThemePalette.custom,
      customTertiarySeedColor: color,
    );

    if (next == _config) {
      return;
    }

    _config = next;
    notifyListeners();
  }

  // Backward-compatible alias for previous single-seed API.
  void setCustomSeedColor(Color color) {
    setCustomPrimarySeedColor(color);
  }

  ThemeMode get themeMode => _config.themeMode;

  ThemeData get lightTheme {
    if (_cachedLightTheme == null || _cachedLightConfig != _config) {
      _cachedLightTheme = MyAppTheme.build(_config, Brightness.light);
      _cachedLightConfig = _config;
    }

    return _cachedLightTheme!;
  }

  ThemeData get darkTheme {
    if (_cachedDarkTheme == null || _cachedDarkConfig != _config) {
      _cachedDarkTheme = MyAppTheme.build(_config, Brightness.dark);
      _cachedDarkConfig = _config;
    }

    return _cachedDarkTheme!;
  }
}
