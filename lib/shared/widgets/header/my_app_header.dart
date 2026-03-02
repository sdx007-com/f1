import 'package:flutter/material.dart';

import '../../../app/theme/my_theme_controller.dart';
import 'my_account_menu_button.dart';
import 'my_brand_logo.dart';
import 'my_theme_mode_switch.dart';

class MyAppHeader extends StatelessWidget implements PreferredSizeWidget {

    final MyThemeController themeController;

    const MyAppHeader({

        super.key,
        required this.themeController,
    });

    @override
    Widget build(BuildContext context) {

        return AppBar(
            title: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                    const MyBrandLogo(size: 40),
                    const SizedBox(width: 12),
                    const Text('Easy Life'),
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