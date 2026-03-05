import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/di/app_scope.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/routing/app_routes.dart';

class MyAccountMenuButton extends StatelessWidget {
  const MyAccountMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    final localeController = AppScope.of(context).localeController;
    final selectedLanguageCode =
        localeController.locale?.languageCode ??
        Localizations.localeOf(context).languageCode;

    return PopupMenuButton<String>(
      icon: const Icon(Icons.person),
      onSelected: (value) {
        switch (value) {
          case 'theme_settings':
            unawaited(Navigator.of(context).pushNamed(AppRoutes.themeSettings));
            return;
          case 'lang_en':
            localeController.setLocale(const Locale('en'));
            return;
          case 'lang_fr':
            localeController.setLocale(const Locale('fr'));
            return;
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem<String>(
          enabled: false,
          child: Text(context.l10n.language),
        ),
        CheckedPopupMenuItem<String>(
          value: 'lang_en',
          checked: selectedLanguageCode == 'en',
          child: Text(context.l10n.languageEnglish),
        ),
        CheckedPopupMenuItem<String>(
          value: 'lang_fr',
          checked: selectedLanguageCode == 'fr',
          child: Text(context.l10n.languageFrench),
        ),
        const PopupMenuDivider(),
        PopupMenuItem<String>(
          value: 'theme_settings',
          child: Text(context.l10n.themeSettings),
        ),
      ],
    );
  }
}
