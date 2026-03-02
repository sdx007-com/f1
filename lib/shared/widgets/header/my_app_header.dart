import 'package:flutter/material.dart';

import '../../../app/theme/my_theme_controller.dart';
import 'my_theme_menu_button.dart';
import 'my_brand_logo.dart';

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
                      // Le logo
                      MyBrandLogo(
                          size: 40, // ajuster la taille selon ton besoin
                      ),
                      const SizedBox(width: 12), // espace entre logo et texte
                      const Text(
                          'Easy Life',
                          /*style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),*/
                    ),
                ],
            ),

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