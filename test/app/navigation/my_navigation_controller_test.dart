import 'package:easy_life/app/navigation/my_app_destination.dart';
import 'package:easy_life/app/navigation/my_navigation_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('navigation index changes', () {
    final nav = MyNavigationController();

    expect(nav.isDashboardVisible, true);

    nav.setIndex(1);

    expect(nav.destination, MyAppDestination.page2);
    expect(nav.index, 1);
    expect(nav.isDashboardVisible, false);
  });

  test('setDestination does not notify when unchanged', () {
    final nav = MyNavigationController();
    int notifyCount = 0;

    nav.addListener(() {
      notifyCount += 1;
    });

    nav.setDestination(MyAppDestination.page1);

    expect(notifyCount, 1);

    nav.setDestination(MyAppDestination.page1);

    expect(notifyCount, 1);
  });

  test('setIndex and showDashboard notify only when state changes', () {
    final nav = MyNavigationController();
    int notifyCount = 0;

    nav.addListener(() {
      notifyCount += 1;
    });

    nav.setIndex(0);

    expect(notifyCount, 1);

    nav.setIndex(0);
    expect(notifyCount, 1);

    nav.showDashboard();
    expect(notifyCount, 2);

    nav.showDashboard();
    expect(notifyCount, 2);
  });
}
