import 'package:flutter_test/flutter_test.dart';

import 'package:easy_life/app/navigation/my_navigation_controller.dart';
import 'package:easy_life/app/navigation/my_app_destination.dart';

void main() {

    test('navigation index changes', () {

        final nav = MyNavigationController();

        nav.setIndex(2);

        expect(nav.destination, MyAppDestination.page2);
    });
}