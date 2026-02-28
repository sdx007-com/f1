import 'package:flutter/material.dart';

import 'my_app_destination.dart';

class MyNavigationController extends ChangeNotifier {

    MyAppDestination _destination = MyAppDestination.home;

    MyAppDestination get destination => _destination;

    int get index => MyAppDestination.values.indexOf(_destination);

    void setDestination(MyAppDestination destination) {

        _destination = destination;

        notifyListeners();
    }

    void setIndex(int index) {

        _destination = MyAppDestination.values[index];

        notifyListeners();
    }
}