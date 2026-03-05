import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';

enum MyAppDestination { home, page1, page2 }

extension MyAppDestinationUi on MyAppDestination {
  String label(BuildContext context) {
    switch (this) {
      case MyAppDestination.home:
        return context.l10n.destinationHome;

      case MyAppDestination.page1:
        return context.l10n.destinationTestPage;

      case MyAppDestination.page2:
        return context.l10n.destinationGraphicChart;
    }
  }

  IconData get iconOutlined {
    switch (this) {
      case MyAppDestination.home:
        return Icons.home_outlined;

      case MyAppDestination.page1:
        return Icons.looks_one_outlined;

      case MyAppDestination.page2:
        return Icons.looks_two_outlined;
    }
  }

  IconData get iconFilled {
    switch (this) {
      case MyAppDestination.home:
        return Icons.home;

      case MyAppDestination.page1:
        return Icons.looks_one;

      case MyAppDestination.page2:
        return Icons.looks_two;
    }
  }
}
