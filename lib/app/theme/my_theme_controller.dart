import 'package:flutter/material.dart';

import 'my_app_theme.dart';
import 'my_theme_config.dart';
import 'my_theme_mode_setting.dart';
import 'my_theme_palette.dart';
import 'my_theme_typography.dart';

class MyThemeController extends ChangeNotifier {

    MyThemeConfig _config = const MyThemeConfig();

    MyThemeConfig get config => _config;

    void setMode(MyThemeModeSetting mode) {

        _config = _config.copyWith(mode: mode);
        notifyListeners();
    }

    void setPalette(MyThemePalette palette) {

        _config = _config.copyWith(palette: palette);
        notifyListeners();
    }

    void setTypography(MyThemeTypography typography) {

        _config = _config.copyWith(typography: typography);
        notifyListeners();
    }

    void setCustomSeedColor(Color color) {

        _config = _config.copyWith(
            palette: MyThemePalette.custom,
            customSeedColor: color,
        );
        notifyListeners();
    }

    ThemeMode get themeMode => _config.themeMode;

    ThemeData get lightTheme {

        return MyAppTheme.build(
            _config,
            Brightness.light,
        );
    }

    ThemeData get darkTheme {

        return MyAppTheme.build(
            _config,
            Brightness.dark,
        );
    }
}