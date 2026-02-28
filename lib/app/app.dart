import 'package:flutter/material.dart';

import 'layout/my_adaptive_scaffold.dart';
import 'navigation/my_navigation_controller.dart';
import 'theme/my_theme_controller.dart';

import '../features/home/home_page.dart';
import '../features/page1/page1_page.dart';
import '../features/page2/page2_page.dart';

import '../shared/widgets/header/my_app_header.dart';

class MyApp extends StatelessWidget {

    final MyThemeController themeController;

    final MyNavigationController navigationController;

    const MyApp({

        super.key,

        required this.themeController,

        required this.navigationController,
    });

    @override
    Widget build(BuildContext context) {

        return AnimatedBuilder(

            animation: Listenable.merge([
                themeController,
                navigationController,
            ]),

            // _ replace context and child here (AnimatedBuilder signature >>> Widget Function(BuildContext context, Widget? child))
            builder: (_, _) {

                final pages = [

                    const HomePage(),
                    const Page1Page(),
                    const Page2Page(),
                ];

                return MaterialApp(

                    debugShowCheckedModeBanner: false,

                    themeMode: themeController.themeMode,

                    theme: themeController.lightTheme,

                    darkTheme: themeController.darkTheme,

                    home: MyAdaptiveScaffold(

                        header: MyAppHeader(
                            themeController: themeController,
                        ),

                        body: pages[navigationController.index],

                        index: navigationController.index,

                        onNavigation:
                            navigationController.setIndex,
                    ),
                );
            },
        );
    }
}