import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/navigation/my_navigation_controller.dart';
import 'app/theme/my_theme_controller.dart';

void main() {

    final themeController = MyThemeController();
    final navigationController = MyNavigationController();

    runApp(
        MyApp(
            themeController: themeController,
            navigationController: navigationController,
        ),
    );
}