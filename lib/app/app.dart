import 'package:flutter/material.dart';

import '../core/di/app_scope.dart';
import '../core/routing/app_routes.dart';
import '../features/home/home_page.dart';
import '../features/page1/page1_page.dart';
import '../features/page2/page2_page.dart';
import '../features/theme_settings/theme_settings_page.dart';
import '../shared/widgets/header/my_app_header.dart';
import 'layout/my_adaptive_scaffold.dart';

class MyApp extends StatelessWidget {

    const MyApp({super.key});

    static const List<Widget> _pages = [
        HomePage(),
        Page1Page(),
        Page2Page(),
    ];

    @override
    Widget build(BuildContext context) {

        final scope = AppScope.of(context);

        return AnimatedBuilder(
            animation: scope.themeController,
            builder: (_, _) {

                return MaterialApp(
                    debugShowCheckedModeBanner: false,
                    themeMode: scope.themeController.themeMode,
                    theme: scope.themeController.lightTheme,
                    darkTheme: scope.themeController.darkTheme,
                    routes: {
                        AppRoutes.themeSettings: (_) => const ThemeSettingsPage(),
                    },
                    home: AnimatedBuilder(
                        animation: scope.navigationController,
                        builder: (_, _) {

                            return MyAdaptiveScaffold(
                                header: const MyAppHeader(),
                                pages: _pages,
                                index: scope.navigationController.index,
                                onNavigation: scope.navigationController.setIndex,
                            );
                        },
                    ),
                );
            },
        );
    }
}
