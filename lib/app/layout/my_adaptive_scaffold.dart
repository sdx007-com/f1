import 'package:flutter/material.dart';

import '../navigation/my_app_destination.dart';
import 'my_window_size_class.dart';

class MyAdaptiveScaffold extends StatelessWidget {

    final PreferredSizeWidget header;
    final List<Widget> pages;
    final int index;
    final ValueChanged<int> onNavigation;

    const MyAdaptiveScaffold({

        super.key,
        required this.header,
        required this.pages,
        required this.index,
        required this.onNavigation,
    });

    @override
    Widget build(BuildContext context) {

        final sizeClass = MyWindowSizeClassResolver.fromMediaQuery(context);

        switch (sizeClass) {

            case MyWindowSizeClass.compact:
                return _mobile(context);

            case MyWindowSizeClass.medium:
                return _tablet(context);

            case MyWindowSizeClass.expanded:
                return _desktop(context);
        }
    }

    Widget _body() {

        return IndexedStack(
            index: index,
            children: pages,
        );
    }

    List<NavigationDestination> _destinations() {

        return const [
            NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
            ),
            NavigationDestination(
                icon: Icon(Icons.looks_one_outlined),
                selectedIcon: Icon(Icons.looks_one),
                label: 'Page 1',
            ),
            NavigationDestination(
                icon: Icon(Icons.looks_two_outlined),
                selectedIcon: Icon(Icons.looks_two),
                label: 'Page 2',
            ),
        ];
    }

    List<NavigationRailDestination> _railDestinations() {

        return const [
            NavigationRailDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: Text('Home'),
            ),
            NavigationRailDestination(
                icon: Icon(Icons.looks_one_outlined),
                selectedIcon: Icon(Icons.looks_one),
                label: Text('Page 1'),
            ),
            NavigationRailDestination(
                icon: Icon(Icons.looks_two_outlined),
                selectedIcon: Icon(Icons.looks_two),
                label: Text('Page 2'),
            ),
        ];
    }

    Widget _mobile(BuildContext context) {

        return Scaffold(
            appBar: header,
            drawer: Drawer(
                child: SafeArea(
                    child: ListView(
                        padding: EdgeInsets.zero,
                        children: [

                            const ListTile(
                                title: Text('Navigation'),
                            ),

                            for (final destination in MyAppDestination.values)
                                ListTile(
                                    selected: MyAppDestination.values.indexOf(destination) == index,
                                    leading: _iconForDestination(destination),
                                    title: Text(_labelForDestination(destination)),
                                    onTap: () {
                                        Navigator.of(context).pop();
                                        onNavigation(MyAppDestination.values.indexOf(destination));
                                    },
                                ),
                        ],
                    ),
                ),
            ),
            body: _body(),
            bottomNavigationBar: NavigationBar(
                selectedIndex: index,
                onDestinationSelected: onNavigation,
                destinations: _destinations(),
            ),
        );
    }

    Widget _tablet(BuildContext context) {

        return Scaffold(
            appBar: header,
            body: Row(
                children: [
                    NavigationRail(
                        selectedIndex: index,
                        onDestinationSelected: onNavigation,
                        destinations: _railDestinations(),
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: _body()),
                ],
            ),
        );
    }

    Widget _desktop(BuildContext context) {

        return Scaffold(
            appBar: header,
            body: Row(
                children: [
                    NavigationRail(
                        extended: true,
                        selectedIndex: index,
                        onDestinationSelected: onNavigation,
                        destinations: _railDestinations(),
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: _body()),
                ],
            ),
        );
    }

    Widget _iconForDestination(MyAppDestination destination) {

        switch (destination) {

            case MyAppDestination.home:
                return const Icon(Icons.home_outlined);

            case MyAppDestination.page1:
                return const Icon(Icons.looks_one_outlined);

            case MyAppDestination.page2:
                return const Icon(Icons.looks_two_outlined);
        }
    }

    String _labelForDestination(MyAppDestination destination) {

        switch (destination) {

            case MyAppDestination.home:
                return 'Home';

            case MyAppDestination.page1:
                return 'Page 1';

            case MyAppDestination.page2:
                return 'Page 2';
        }
    }
}