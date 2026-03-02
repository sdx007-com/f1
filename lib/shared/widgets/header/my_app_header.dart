import 'package:flutter/material.dart';

import '../../../core/di/app_scope.dart';
import 'my_account_menu_button.dart';
import 'my_brand_logo.dart';
import 'my_theme_mode_switch.dart';

class MyAppHeader extends StatelessWidget implements PreferredSizeWidget {
  const MyAppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = AppScope.of(context).themeController;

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
