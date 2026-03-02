import 'package:flutter/material.dart';

import '../../../app/theme/my_theme_controller.dart';
import '../../../app/theme/my_theme_mode_setting.dart';

class MyThemeModeSwitch extends StatelessWidget {

    final MyThemeController controller;

    const MyThemeModeSwitch({
        super.key,
        required this.controller,
    });

    @override
    Widget build(BuildContext context) {

        return SegmentedButton<MyThemeModeSetting>(
            segments: const [
                ButtonSegment(
                    value: MyThemeModeSetting.system,
                    label: Text('System'),
                    icon: Icon(Icons.brightness_auto),
                ),
                ButtonSegment(
                    value: MyThemeModeSetting.light,
                    label: Text('Light'),
                    icon: Icon(Icons.light_mode),
                ),
                ButtonSegment(
                    value: MyThemeModeSetting.dark,
                    label: Text('Dark'),
                    icon: Icon(Icons.dark_mode),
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