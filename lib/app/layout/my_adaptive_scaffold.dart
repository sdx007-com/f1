import 'package:flutter/material.dart';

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

        final width = MediaQuery.of(context).size.width;

        if (width >= 1024) {
            return _desktop(context);
        }

        if (width >= 600) {
            return _tablet(context);
        }

        return _mobile(context);
    }

    Widget _body() {

        return IndexedStack(
            index: index,
            children: pages,
        );
    }

    Widget _mobile(BuildContext context) {

        return Scaffold(

            appBar: header,

            body: _body(),

            bottomNavigationBar: BottomNavigationBar(

                currentIndex: index,

                onTap: onNavigation,

                items: const [

                    BottomNavigationBarItem(
                        icon: Icon(Icons.home),
                        label: 'Home',
                    ),

                    BottomNavigationBarItem(
                        icon: Icon(Icons.looks_one),
                        label: 'Page1',
                    ),

                    BottomNavigationBarItem(
                        icon: Icon(Icons.looks_two),
                        label: 'Page2',
                    ),
                ],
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

                        destinations: const [

                            NavigationRailDestination(
                                icon: Icon(Icons.home),
                                label: Text('Home'),
                            ),

                            NavigationRailDestination(
                                icon: Icon(Icons.looks_one),
                                label: Text('Page1'),
                            ),

                            NavigationRailDestination(
                                icon: Icon(Icons.looks_two),
                                label: Text('Page2'),
                            ),
                        ],
                    ),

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

                        destinations: const [

                            NavigationRailDestination(
                                icon: Icon(Icons.home),
                                label: Text('Home'),
                            ),

                            NavigationRailDestination(
                                icon: Icon(Icons.looks_one),
                                label: Text('Page1'),
                            ),

                            NavigationRailDestination(
                                icon: Icon(Icons.looks_two),
                                label: Text('Page2'),
                            ),
                        ],
                    ),

                    Expanded(child: _body()),
                ],
            ),
        );
    }
}