import 'package:flutter/material.dart';

import 'my_app_destination.dart';

class MyNavigationController extends ChangeNotifier {
  MyAppDestination _destination = MyAppDestination.page1;
  bool _isDashboardVisible = true;

  MyAppDestination get destination => _destination;
  bool get isDashboardVisible => _isDashboardVisible;

  int get index => _destination.index;

  void setDestination(MyAppDestination destination) {
    if (_destination == destination && !_isDashboardVisible) {
      return;
    }

    _destination = destination;
    _isDashboardVisible = false;

    notifyListeners();
  }

  void setIndex(int index) {
    final next = MyAppDestination.values[index];

    if (_destination == next && !_isDashboardVisible) {
      return;
    }

    _destination = next;
    _isDashboardVisible = false;

    notifyListeners();
  }

  void showDashboard() {
    if (_isDashboardVisible) {
      return;
    }

    _isDashboardVisible = true;

    notifyListeners();
  }
}
