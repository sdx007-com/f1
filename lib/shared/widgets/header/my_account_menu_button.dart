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
    const popupWidth = 240.0;
    final isTouchPrimaryInput =
        !WidgetsBinding.instance.mouseTracker.mouseIsConnected;

    return Builder(
      builder: (buttonContext) => IconButton(
        icon: const Icon(Icons.person),
        onPressed: () async {
          final overlay =
              Overlay.of(buttonContext).context.findRenderObject() as RenderBox;
          final button = buttonContext.findRenderObject() as RenderBox;
          final topRight = button.localToGlobal(
            Offset(button.size.width, 0),
            ancestor: overlay,
          );
          final right = overlay.size.width - topRight.dx;

          final selected = await showMenu<String>(
            context: buttonContext,
            constraints: const BoxConstraints.tightFor(width: popupWidth),
            position: RelativeRect.fromLTRB(
              topRight.dx,
              kToolbarHeight,
              right,
              overlay.size.height - kToolbarHeight,
            ),
            items: [
              PopupMenuItem<String>(
                enabled: false,
                child: Text(context.l10n.language),
              ),
              PopupMenuItem<String>(
                enabled: false,
                child: SizedBox(
                  width: double.infinity,
                  child: DropdownMenu<String>(
                    expandedInsets: EdgeInsets.zero,
                    requestFocusOnTap: !isTouchPrimaryInput,
                    enableSearch: !isTouchPrimaryInput,
                    initialSelection: selectedLanguageCode,
                    dropdownMenuEntries: [
                      DropdownMenuEntry<String>(
                        value: 'en',
                        label: context.l10n.languageEnglish,
                      ),
                      DropdownMenuEntry<String>(
                        value: 'fr',
                        label: context.l10n.languageFrench,
                      ),
                    ],
                    onSelected: (value) {
                      if (value == null) {
                        return;
                      }
                      localeController.setLocale(Locale(value));
                      Navigator.of(buttonContext).pop();
                    },
                  ),
                ),
              ),
              const PopupMenuDivider(),
              PopupMenuItem<String>(
                value: 'theme_settings',
                child: Text(context.l10n.themeSettings),
              ),
            ],
          );

          if (!buttonContext.mounted) {
            return;
          }

          switch (selected) {
            case 'theme_settings':
              unawaited(
                Navigator.of(buttonContext).pushNamed(AppRoutes.themeSettings),
              );
              return;
            case null:
              return;
          }
        },
      ),
    );
  }
}
