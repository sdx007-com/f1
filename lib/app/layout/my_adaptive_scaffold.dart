import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';
import '../../shared/widgets/header/my_app_header.dart';
import '../navigation/my_app_destination.dart';
import 'my_window_size_class.dart';

class MyAdaptiveScaffold extends StatefulWidget {
  const MyAdaptiveScaffold({
    required this.dashboardPage,
    required this.isDashboardVisible,
    required this.pages,
    required this.index,
    required this.onNavigation,
    super.key,
  });

  final Widget dashboardPage;
  final bool isDashboardVisible;
  final List<Widget> pages;
  final int index;
  final ValueChanged<int> onNavigation;

  @override
  State<MyAdaptiveScaffold> createState() => _MyAdaptiveScaffoldState();
}

class _MyAdaptiveScaffoldState extends State<MyAdaptiveScaffold> {
  final GlobalKey<ScaffoldState> _mobileScaffoldKey =
      GlobalKey<ScaffoldState>();
  bool _isRailExpanded = true;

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
    if (widget.isDashboardVisible) {
      return widget.dashboardPage;
    }

    return IndexedStack(index: widget.index, children: widget.pages);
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
      key: _mobileScaffoldKey,
      appBar: MyAppHeader(
        onMenuPressed: () {
          _mobileScaffoldKey.currentState?.openDrawer();
        },
      ),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              ListTile(title: Text(context.l10n.navigation)),

              for (final destination in MyAppDestination.values)
                ListTile(
                  selected: destination.index == widget.index,
                  leading: Icon(destination.iconOutlined),
                  title: Text(destination.label(context)),
                  onTap: () {
                    Navigator.of(context).pop();
                    widget.onNavigation(destination.index);
                  },
                ),
            ],
          ),
        ),
      ),
      body: _body(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: widget.index,
        onDestinationSelected: widget.onNavigation,
        destinations: _destinations(context),
      ),
    );
  }

  Widget _tablet(BuildContext context) {
    return Scaffold(
      appBar: MyAppHeader(
        onMenuPressed: () {
          setState(() {
            _isRailExpanded = !_isRailExpanded;
          });
        },
      ),
      body: Row(
        children: [
          NavigationRail(
            extended: _isRailExpanded,
            selectedIndex: widget.index,
            onDestinationSelected: widget.onNavigation,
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
      appBar: MyAppHeader(
        onMenuPressed: () {
          setState(() {
            _isRailExpanded = !_isRailExpanded;
          });
        },
      ),
      body: Row(
        children: [
          NavigationRail(
            extended: _isRailExpanded,
            selectedIndex: widget.index,
            onDestinationSelected: widget.onNavigation,
            destinations: _railDestinations(context),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: _body()),
        ],
      ),
    );
  }
}
