import 'package:flutter/material.dart';

import '../../../app/theme/my_theme_controller.dart';
import 'my_theme_menu_button.dart';

class MyAppHeader extends StatelessWidget implements PreferredSizeWidget {

    final MyThemeController themeController;

    const MyAppHeader({

        super.key,

        required this.themeController,
    });

    @override
    Widget build(BuildContext context) {

        return AppBar(

            title: const Text('Easy Life'),

            actions: [

                MyThemeMenuButton(
                    controller: themeController,
                ),
            ],
        );
    }

    @override
    Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}