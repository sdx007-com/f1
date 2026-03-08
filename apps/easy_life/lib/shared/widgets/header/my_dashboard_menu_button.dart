import 'package:flutter/material.dart';

import '../../../core/di/my_app_scope.dart';
import '../../../core/l10n/l10n.dart';

class MyDashboardMenuButton extends StatelessWidget {
  const MyDashboardMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    final navigationController = MyAppScope.of(context).navigationController;
    const popupWidth = 240.0;

    return Builder(
      builder: (buttonContext) => IconButton(
        icon: const Icon(Icons.dashboard_customize_outlined),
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
                value: 'home',
                child: Text(context.l10n.destinationHome),
              ),
            ],
          );

          if (!buttonContext.mounted) {
            return;
          }

          switch (selected) {
            case 'home':
              navigationController.showDashboard();
              return;
            case null:
              return;
          }
        },
      ),
    );
  }
}
