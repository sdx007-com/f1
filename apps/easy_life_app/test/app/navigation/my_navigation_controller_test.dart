import 'package:easy_life/app/navigation/my_navigation_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('navigation index changes and hides dashboard', () {
    final nav = MyNavigationController();

    expect(nav.index, 0);
    expect(nav.isDashboardVisible, true);

    nav.setIndex(1);

    expect(nav.index, 1);
    expect(nav.isDashboardVisible, false);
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
