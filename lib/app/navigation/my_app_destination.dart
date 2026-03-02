import 'package:flutter/material.dart';

enum MyAppDestination {

    home,

    page1,

    page2,
}

extension MyAppDestinationUi on MyAppDestination {

    String get label {

        switch (this) {

            case MyAppDestination.home:
                return 'Home';

            case MyAppDestination.page1:
                return 'Page 1';

            case MyAppDestination.page2:
                return 'Page 2';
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