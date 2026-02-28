import 'package:flutter/material.dart';

import '../../../app/theme/my_theme_controller.dart';
import '../../../app/theme/my_theme_palette.dart';
import '../../../app/theme/my_theme_typography.dart';
import '../../../app/theme/my_theme_mode_setting.dart';

class MyThemeMenuButton extends StatelessWidget {

    final MyThemeController controller;

    const MyThemeMenuButton({

        super.key,

        required this.controller,
    });

    @override
    Widget build(BuildContext context) {

        return PopupMenuButton<String>(

            icon: const Icon(Icons.palette),

            onSelected: (value) {

                switch (value) {

                    case 'light':
                        controller.setMode(MyThemeModeSetting.light);
                        break;

                    case 'dark':
                        controller.setMode(MyThemeModeSetting.dark);
                        break;

                    case 'orange':
                        controller.setPalette(MyThemePalette.orange);
                        break;

                    case 'french':
                        controller.setTypography(MyThemeTypography.frenchTouch);
                        break;
                }
            },

            itemBuilder: (context) => const [

                PopupMenuItem(
                    value: 'light',
                    child: Text('Light'),
                ),

                PopupMenuItem(
                    value: 'dark',
                    child: Text('Dark'),
                ),

                PopupMenuItem(
                    value: 'orange',
                    child: Text('Orange'),
                ),

                PopupMenuItem(
                    value: 'french',
                    child: Text('FrenchTouch'),
                ),
            ],
        );
    }
}