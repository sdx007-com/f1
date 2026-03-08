import 'package:flutter/material.dart';

import '../core/di/app_scope.dart';
import '../core/routing/app_routes.dart';
import '../features/home_page/home_page.dart';
import '../features/theme_settings_page/theme_settings_page.dart';
import '../l10n/app_localizations.dart';
import 'layout/my_adaptive_scaffold.dart';
import 'locale/my_locale_controller.dart';
import 'modules/my_feature_module.dart';
import 'modules/my_feature_modules_registry.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static final List<MyFeatureModule> _modules = buildMyFeatureModules();

  static Iterable<LocalizationsDelegate<dynamic>>
  _moduleLocalizationsDelegates() {
    final seenTypes = <Type>{};

    return _modules
        .expand((module) => module.localizationsDelegates)
        .where((delegate) => seenTypes.add(delegate.runtimeType));
  }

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
          localizationsDelegates: [
            ...AppLocalizations.localizationsDelegates,
            ..._moduleLocalizationsDelegates(),
          ],
          supportedLocales: MyLocaleController.supportedLocales,
          themeMode: scope.themeController.themeMode,
          theme: scope.themeController.lightTheme,
          darkTheme: scope.themeController.darkTheme,
          routes: {AppRoutes.themeSettings: (_) => const ThemeSettingsPage()},
          home: AnimatedBuilder(
            animation: scope.navigationController,
            builder: (_, _) {
              return MyAdaptiveScaffold(
                dashboardPage: const HomePage(),
                isDashboardVisible:
                    scope.navigationController.isDashboardVisible,
                modules: _modules,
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
