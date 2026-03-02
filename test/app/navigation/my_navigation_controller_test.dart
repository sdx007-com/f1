import 'package:flutter_test/flutter_test.dart';

import 'package:easy_life/app/navigation/my_navigation_controller.dart';
import 'package:easy_life/app/navigation/my_app_destination.dart';

void main() {

    test('navigation index changes', () {

        final nav = MyNavigationController();

        nav.setIndex(2);

        expect(nav.destination, MyAppDestination.page2);
        expect(nav.index, 2);
    });

    test('setDestination does not notify when unchanged', () {

        final nav = MyNavigationController();
        int notifyCount = 0;

        nav.addListener(() {
            notifyCount += 1;
        });

        nav.setDestination(MyAppDestination.home);

        expect(notifyCount, 0);
    });

    test('setIndex does not notify when unchanged', () {

        final nav = MyNavigationController();
        int notifyCount = 0;

        nav.addListener(() {
            notifyCount += 1;
        });

        nav.setIndex(0);

        expect(notifyCount, 0);
    });
}