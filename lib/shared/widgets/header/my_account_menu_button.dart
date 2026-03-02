import 'package:flutter/material.dart';

class MyAccountMenuButton extends StatelessWidget {

    const MyAccountMenuButton({super.key});

    @override
    Widget build(BuildContext context) {

        return PopupMenuButton<String>(
            icon: const Icon(Icons.person),
            onSelected: (value) {

                switch (value) {

                    case 'theme_settings':
                        Navigator.of(context).pushNamed('/theme-settings');
                        break;
                }
            },
            itemBuilder: (_) => const [
                PopupMenuItem(
                    value: 'theme_settings',
                    child: Text('Theme settings'),
                ),
            ],
        );
    }
}