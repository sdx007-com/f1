import 'package:flutter/material.dart';

import '../../app/locale/my_locale_controller.dart';
import '../../app/navigation/my_navigation_controller.dart';
import '../../app/theme/my_theme_controller.dart';

class AppScope extends StatefulWidget {
  const AppScope({required this.child, super.key});

  final Widget child;

  static AppScopeData of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<_AppScopeInherited>();

    assert(
      scope != null,
      'AppScope.of() called with a context that does not contain an AppScope.',
    );

    return scope!.data;
  }

  @override
  State<AppScope> createState() => _AppScopeState();
}

class _AppScopeState extends State<AppScope> {
  late final MyThemeController _themeController;
  late final MyNavigationController _navigationController;
  late final MyLocaleController _localeController;

  @override
  void initState() {
    super.initState();

    _themeController = MyThemeController();
    _navigationController = MyNavigationController();
    _localeController = MyLocaleController();
  }

  @override
  void dispose() {
    _themeController.dispose();
    _navigationController.dispose();
    _localeController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _AppScopeInherited(
      data: AppScopeData(
        themeController: _themeController,
        navigationController: _navigationController,
        localeController: _localeController,
      ),
      child: widget.child,
    );
  }
}

@immutable
class AppScopeData {
  const AppScopeData({
    required this.themeController,
    required this.navigationController,
    required this.localeController,
  });

  final MyThemeController themeController;
  final MyNavigationController navigationController;
  final MyLocaleController localeController;
}

class _AppScopeInherited extends InheritedWidget {
  const _AppScopeInherited({required this.data, required super.child});

  final AppScopeData data;

  @override
  bool updateShouldNotify(_AppScopeInherited oldWidget) {
    return false;
  }
}
