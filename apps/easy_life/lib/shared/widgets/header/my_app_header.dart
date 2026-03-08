import 'package:flutter/material.dart';

import '../../../core/di/my_app_scope.dart';
import '../../../core/l10n/l10n.dart';
import 'my_account_menu_button.dart';
import 'my_brand_logo.dart';
import 'my_dashboard_menu_button.dart';
import 'my_theme_mode_switch.dart';

class MyAppHeader extends StatelessWidget implements PreferredSizeWidget {
  const MyAppHeader({required this.onMenuPressed, super.key});

  final VoidCallback onMenuPressed;

  @override
  Widget build(BuildContext context) {
    final themeController = MyAppScope.of(context).themeController;

    return AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: const Icon(Icons.menu),
        onPressed: onMenuPressed,
      ),
      title: Row(
        children: [
          const MyBrandLogo(size: 40),
          const SizedBox(width: 12),
          Text(context.l10n.appTitle),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: MyThemeModeSwitch(controller: themeController),
        ),
        const MyDashboardMenuButton(),
        const MyAccountMenuButton(),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
