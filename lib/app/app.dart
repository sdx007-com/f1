import 'package:flutter/material.dart';

import '../core/di/app_scope.dart';
import '../core/routing/app_routes.dart';
import '../features/graphic_charter_page/graphic_charter_page.dart';
import '../features/home_page/home_page.dart';
import '../features/test_page/test_page.dart';
import '../features/theme_settings_page/theme_settings_page.dart';
import '../l10n/app_localizations.dart';
import '../shared/widgets/header/my_app_header.dart';
import 'layout/my_adaptive_scaffold.dart';
import 'locale/my_locale_controller.dart';

class MyApp extends StatelessWidget {

    const MyApp({super.key});

    static const List<Widget> _pages = [
        HomePage(),
        TestPage(),
        GraphicChartPage(),
    ];

    @override
    Widget build(BuildContext context) {

        final scope = AppScope.of(context);

        return AnimatedBuilder(
            animation: Listenable.merge([
                scope.themeController,
                scope.localeController,
            ]),
            builder: (_, _) {

        return MaterialApp(
                    debugShowCheckedModeBanner: false,
                    locale: scope.localeController.locale,
                    localizationsDelegates: AppLocalizations.localizationsDelegates,
                    supportedLocales: MyLocaleController.supportedLocales,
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
