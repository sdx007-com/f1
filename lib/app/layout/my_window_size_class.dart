import 'package:flutter/material.dart';

enum MyWindowSizeClass {

    compact,
    medium,
    expanded,
}

class MyWindowSizeClassResolver {

    static MyWindowSizeClass fromMediaQuery(BuildContext context) {

        final width = MediaQuery.sizeOf(context).width;

        if (width < 600) {
            return MyWindowSizeClass.compact;
        }

        if (width < 840) {
            return MyWindowSizeClass.medium;
        }

        return MyWindowSizeClass.expanded;
    }
}