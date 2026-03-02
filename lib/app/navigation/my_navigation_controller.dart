import 'package:flutter/material.dart';

import 'my_app_destination.dart';

class MyNavigationController extends ChangeNotifier {

    MyAppDestination _destination = MyAppDestination.home;

    MyAppDestination get destination => _destination;

    int get index => _destination.index;

    void setDestination(MyAppDestination destination) {

        if (_destination == destination) {
            return;
        }

        _destination = destination;

        notifyListeners();
    }

    void setIndex(int index) {

        final next = MyAppDestination.values[index];

        if (_destination == next) {
            return;
        }

        _destination = next;

        notifyListeners();
    }
}