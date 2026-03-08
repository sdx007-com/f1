import 'package:flutter/material.dart';

import '../../../app/theme/my_theme_controller.dart';
import '../../../app/theme/my_theme_mode_setting.dart';

class MyThemeModeSwitch extends StatelessWidget {
  const MyThemeModeSwitch({required this.controller, super.key});

  final MyThemeController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, _) {
        final mode = controller.config.mode;
        final isDarkSelected = switch (mode) {
          MyThemeModeSetting.dark => true,
          MyThemeModeSetting.light => false,
          MyThemeModeSetting.system =>
            MediaQuery.platformBrightnessOf(context) == Brightness.dark,
        };

        return Switch(
          value: isDarkSelected,
          onChanged: (isDark) {
            controller.setMode(
              isDark ? MyThemeModeSetting.dark : MyThemeModeSetting.light,
            );
          },
          thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
            final selected = states.contains(WidgetState.selected);
            return Icon(
              selected ? Icons.dark_mode : Icons.light_mode,
              size: 16,
            );
          }),
        );
      },
    );
  }
}
