import 'package:flutter/material.dart';

import '../features/home/home_page.dart';
import '../features/page1/page1_page.dart';
import '../features/page2/page2_page.dart';
import '../features/theme_settings/theme_settings_page.dart';
import '../shared/widgets/header/my_app_header.dart';
import 'layout/my_adaptive_scaffold.dart';
import 'navigation/my_navigation_controller.dart';
import 'theme/my_theme_controller.dart';

class MyApp extends StatelessWidget {

    const MyApp({

        required this.themeController, required this.navigationController, super.key,
    });

    final MyThemeController themeController;
    final MyNavigationController navigationController;

    static const List<Widget> _pages = [
        HomePage(),
        Page1Page(),
        Page2Page(),
    ];

    @override
    Widget build(BuildContext context) {

        return AnimatedBuilder(
            animation: themeController,
            builder: (_, _) {

                return MaterialApp(
                    debugShowCheckedModeBanner: false,
                    themeMode: themeController.themeMode,
                    theme: themeController.lightTheme,
                    darkTheme: themeController.darkTheme,
                    routes: {
                        '/theme-settings': (_) => ThemeSettingsPage(
                            themeController: themeController,
                        ),
                    },
                    home: AnimatedBuilder(
                        animation: navigationController,
                        builder: (_, _) {

                            return MyAdaptiveScaffold(
                                header: MyAppHeader(
                                    themeController: themeController,
                                ),
                                pages: _pages,
                                index: navigationController.index,
                                onNavigation: navigationController.setIndex,
                            );
                        },
                    ),
                );
            },
        );
    }
}