import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';
import '../navigation/my_app_destination.dart';
import 'my_window_size_class.dart';

class MyAdaptiveScaffold extends StatelessWidget {
  const MyAdaptiveScaffold({
    required this.header,
    required this.pages,
    required this.index,
    required this.onNavigation,
    super.key,
  });

  final PreferredSizeWidget header;
  final List<Widget> pages;
  final int index;
  final ValueChanged<int> onNavigation;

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
    return IndexedStack(index: index, children: pages);
  }

  List<NavigationDestination> _destinations(BuildContext context) {
    return [
      for (final destination in MyAppDestination.values)
        NavigationDestination(
          icon: Icon(destination.iconOutlined),
          selectedIcon: Icon(destination.iconFilled),
          label: destination.label(context),
        ),
    ];
  }

  List<NavigationRailDestination> _railDestinations(BuildContext context) {
    return [
      for (final destination in MyAppDestination.values)
        NavigationRailDestination(
          icon: Icon(destination.iconOutlined),
          selectedIcon: Icon(destination.iconFilled),
          label: Text(destination.label(context)),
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
              ListTile(title: Text(context.l10n.navigation)),

              for (final destination in MyAppDestination.values)
                ListTile(
                  selected: destination.index == index,
                  leading: Icon(destination.iconOutlined),
                  title: Text(destination.label(context)),
                  onTap: () {
                    Navigator.of(context).pop();
                    onNavigation(destination.index);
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
        destinations: _destinations(context),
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
            destinations: _railDestinations(context),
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
            destinations: _railDestinations(context),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: _body()),
        ],
      ),
    );
  }
}
