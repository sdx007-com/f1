import 'package:flutter/material.dart';

import '../../app/locale/my_locale_controller.dart';
import '../../app/navigation/my_navigation_controller.dart';
import '../../app/theme/my_theme_controller.dart';

class MyAppScope extends StatefulWidget {
  const MyAppScope({required this.child, super.key});

  final Widget child;

  static MyAppScopeData of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<_MyAppScopeInherited>();

    assert(
      scope != null,
      'MyAppScope.of() called with a context that does not contain an MyAppScope.',
    );

    return scope!.data;
  }

  @override
  State<MyAppScope> createState() => _MyAppScopeState();
}

class _MyAppScopeState extends State<MyAppScope> {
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
    return _MyAppScopeInherited(
      data: MyAppScopeData(
        themeController: _themeController,
        navigationController: _navigationController,
        localeController: _localeController,
      ),
      child: widget.child,
    );
  }
}

@immutable
class MyAppScopeData {
  const MyAppScopeData({
    required this.themeController,
    required this.navigationController,
    required this.localeController,
  });

  final MyThemeController themeController;
  final MyNavigationController navigationController;
  final MyLocaleController localeController;
}

class _MyAppScopeInherited extends InheritedWidget {
  const _MyAppScopeInherited({required this.data, required super.child});

  final MyAppScopeData data;

  @override
  bool updateShouldNotify(_MyAppScopeInherited oldWidget) {
    return false;
  }
}
