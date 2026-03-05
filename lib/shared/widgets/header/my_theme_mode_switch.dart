import 'package:flutter/material.dart';

import '../../../app/theme/my_theme_controller.dart';
import '../../../app/theme/my_theme_mode_setting.dart';
import '../../../core/l10n/l10n.dart';

class MyThemeModeSwitch extends StatelessWidget {
  const MyThemeModeSwitch({required this.controller, super.key});

  final MyThemeController controller;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<MyThemeModeSetting>(
      segments: [
        ButtonSegment(
          value: MyThemeModeSetting.system,
          label: Text(context.l10n.system),
          icon: const Icon(Icons.brightness_auto),
        ),
        ButtonSegment(
          value: MyThemeModeSetting.light,
          label: Text(context.l10n.light),
          icon: const Icon(Icons.light_mode),
        ),
        ButtonSegment(
          value: MyThemeModeSetting.dark,
          label: Text(context.l10n.dark),
          icon: const Icon(Icons.dark_mode),
        ),
      ],
      selected: <MyThemeModeSetting>{controller.config.mode},
      onSelectionChanged: (selection) {
        if (selection.isEmpty) {
          return;
        }
        controller.setMode(selection.first);
      },
    );
  }
}
