import 'package:flutter/material.dart';

import '../../../app/theme/my_theme_controller.dart';
import 'my_account_menu_button.dart';
import 'my_brand_logo.dart';
import 'my_theme_mode_switch.dart';

class MyAppHeader extends StatelessWidget implements PreferredSizeWidget {

    const MyAppHeader({

        required this.themeController, super.key,
    });

    final MyThemeController themeController;

    @override
    Widget build(BuildContext context) {

        return AppBar(
            title: const Row(
                children: [
                    MyBrandLogo(size: 40),
                    SizedBox(width: 12),
                    Text('Easy Life'),
                ],
            ),
            actions: [
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: MyThemeModeSwitch(controller: themeController),
                ),
                const MyAccountMenuButton(),
            ],
        );
    }

    @override
    Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}