import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/navigation/my_navigation_controller.dart';
import 'app/theme/my_theme_controller.dart';

void main() {

    WidgetsFlutterBinding.ensureInitialized();

    runApp(const MyAppBootstrap());
}

class MyAppBootstrap extends StatefulWidget {

    const MyAppBootstrap({super.key});

    @override
    State<MyAppBootstrap> createState() => _MyAppBootstrapState();
}

class _MyAppBootstrapState extends State<MyAppBootstrap> {

    late final MyThemeController _themeController;
    late final MyNavigationController _navigationController;

    @override
    void initState() {

        super.initState();

        _themeController = MyThemeController();
        _navigationController = MyNavigationController();
    }

    @override
    void dispose() {

        _themeController.dispose();
        _navigationController.dispose();

        super.dispose();
    }

    @override
    Widget build(BuildContext context) {

        return MyApp(
            themeController: _themeController,
            navigationController: _navigationController,
        );
    }
}