import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';
import '../../shared/widgets/header/my_app_header.dart';
import '../modules/my_feature_module.dart';
import 'my_window_size_class_resolver.dart';

class MyAdaptiveScaffold extends StatefulWidget {
  const MyAdaptiveScaffold({
    required this.dashboardPage,
    required this.isDashboardVisible,
    required this.modules,
    required this.index,
    required this.onNavigation,
    super.key,
  }) : assert(modules.length > 0, 'At least one feature module is required.');

  final Widget dashboardPage;
  final bool isDashboardVisible;
  final List<MyFeatureModule> modules;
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

    return IndexedStack(
      index: widget.index,
      children: [for (final module in widget.modules) module.page],
    );
  }

  List<NavigationDestination> _destinations(BuildContext context) {
    return [
      for (final module in widget.modules)
        NavigationDestination(
          icon: Icon(module.iconOutlined),
          selectedIcon: Icon(module.iconFilled),
          label: module.navigationLabel(context),
        ),
    ];
  }

  List<NavigationRailDestination> _railDestinations(BuildContext context) {
    return [
      for (final module in widget.modules)
        NavigationRailDestination(
          icon: Icon(module.iconOutlined),
          selectedIcon: Icon(module.iconFilled),
          label: Text(module.navigationLabel(context)),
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

              for (var i = 0; i < widget.modules.length; i++)
                ListTile(
                  selected: i == widget.index,
                  leading: Icon(widget.modules[i].iconOutlined),
                  title: Text(widget.modules[i].navigationLabel(context)),
                  onTap: () {
                    Navigator.of(context).pop();
                    widget.onNavigation(i);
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
