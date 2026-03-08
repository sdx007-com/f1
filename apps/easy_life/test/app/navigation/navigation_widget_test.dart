import 'package:easy_life/app/layout/my_adaptive_scaffold.dart';
import 'package:easy_life/app/locale/my_locale_controller.dart';
import 'package:easy_life/app/modules/my_feature_module.dart';
import 'package:easy_life/core/di/my_app_scope.dart';
import 'package:easy_life/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('mobile: burger is visible and bottom navigation works', (
    tester,
  ) async {
    await _pumpHost(tester, viewportSize: const Size(500, 844));

    expect(find.byIcon(Icons.menu), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.text('home'), findsOneWidget);
    expect(find.text('Home'), findsNothing);

    final navBar = tester.widget<NavigationBar>(find.byType(NavigationBar));
    expect(navBar.destinations.length, 2);

    await tester.tap(find.text('Graphic Chart').last);
    await tester.pumpAndSettle();

    expect(find.text('page2'), findsOneWidget);
  });

  testWidgets('tablet: burger toggles rail extended/icon-only', (tester) async {
    await _pumpHost(tester, viewportSize: const Size(700, 900));

    expect(find.byIcon(Icons.menu), findsOneWidget);
    expect(find.byType(NavigationRail), findsOneWidget);

    NavigationRail rail = tester.widget(find.byType(NavigationRail));
    expect(rail.extended, true);

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    rail = tester.widget(find.byType(NavigationRail));
    expect(rail.extended, false);

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    rail = tester.widget(find.byType(NavigationRail));
    expect(rail.extended, true);
    expect(rail.destinations.length, 2);
  });

  testWidgets('desktop: burger toggles rail extended/icon-only', (
    tester,
  ) async {
    await _pumpHost(tester, viewportSize: const Size(1200, 900));

    expect(find.byIcon(Icons.menu), findsOneWidget);
    expect(find.byType(NavigationRail), findsOneWidget);

    NavigationRail rail = tester.widget(find.byType(NavigationRail));
    expect(rail.extended, true);

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    rail = tester.widget(find.byType(NavigationRail));
    expect(rail.extended, false);

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    rail = tester.widget(find.byType(NavigationRail));
    expect(rail.extended, true);
    expect(rail.destinations.length, 2);
  });
}

Future<void> _pumpHost(
  WidgetTester tester, {
  required Size viewportSize,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: MyLocaleController.supportedLocales,
      home: MediaQuery(
        data: MediaQueryData(size: viewportSize),
        child: const MyAppScope(child: _Host()),
      ),
    ),
  );
}

class _Host extends StatefulWidget {
  const _Host();

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  static final List<MyFeatureModule> _modules = [
    MyFeatureModule(
      id: 'page1',
      navigationLabel: (_) => 'Test page',
      iconOutlined: Icons.looks_one_outlined,
      iconFilled: Icons.looks_one,
      page: const Center(child: Text('page1')),
    ),
    MyFeatureModule(
      id: 'page2',
      navigationLabel: (_) => 'Graphic Chart',
      iconOutlined: Icons.looks_two_outlined,
      iconFilled: Icons.looks_two,
      page: const Center(child: Text('page2')),
    ),
  ];

  int index = 0;
  bool isDashboardVisible = true;

  @override
  Widget build(BuildContext context) {
    return MyAdaptiveScaffold(
      dashboardPage: const Center(child: Text('home')),
      isDashboardVisible: isDashboardVisible,
      index: index,
      modules: _modules,
      onNavigation: (i) {
        setState(() {
          index = i;
          isDashboardVisible = false;
        });
      },
    );
  }
}
