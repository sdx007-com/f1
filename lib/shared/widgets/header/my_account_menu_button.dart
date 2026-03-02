import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/routing/app_routes.dart';

class MyAccountMenuButton extends StatelessWidget {
  const MyAccountMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.person),
      onSelected: (value) {
        switch (value) {
          case 'theme_settings':
            unawaited(Navigator.of(context).pushNamed(AppRoutes.themeSettings));
        }
      },
      itemBuilder: (_) => const [
        PopupMenuItem(value: 'theme_settings', child: Text('Theme settings')),
      ],
    );
  }
}
