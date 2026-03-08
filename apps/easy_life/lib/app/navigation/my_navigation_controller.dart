import 'package:flutter/material.dart';

class MyNavigationController extends ChangeNotifier {
  int _index = 0;
  bool _isDashboardVisible = true;

  bool get isDashboardVisible => _isDashboardVisible;
  int get index => _index;

  void setIndex(int index) {
    if (_index == index && !_isDashboardVisible) {
      return;
    }

    _index = index;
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
