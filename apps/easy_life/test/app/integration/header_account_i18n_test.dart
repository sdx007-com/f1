import 'package:easy_life/app/my_app.dart';
import 'package:easy_life/core/di/my_app_scope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'account menu switches app locale from EN to FR and updates UI text',
    (tester) async {
      tester.binding.platformDispatcher.localeTestValue = const Locale('en');
      addTearDown(tester.binding.platformDispatcher.clearLocaleTestValue);

      await tester.pumpWidget(const MyAppScope(child: MyApp()));
      await tester.pumpAndSettle();

      expect(find.text('Home'), findsWidgets);

      await tester.tap(find.byIcon(Icons.person));
      await tester.pumpAndSettle();

      final dropdown = tester.widget<DropdownMenu<String>>(
        find.byType(DropdownMenu<String>),
      );
      dropdown.onSelected?.call('fr');
      await tester.pumpAndSettle();

      expect(find.text('Accueil'), findsWidgets);
    },
  );

  testWidgets('account menu appears below app bar', (tester) async {
    tester.binding.platformDispatcher.localeTestValue = const Locale('en');
    addTearDown(tester.binding.platformDispatcher.clearLocaleTestValue);

    await tester.pumpWidget(const MyAppScope(child: MyApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();

    final menuHeaderTop = tester.getTopLeft(find.text('Language')).dy;
    expect(menuHeaderTop, greaterThanOrEqualTo(kToolbarHeight));
  });

  testWidgets('account menu opens theme settings route', (tester) async {
    tester.binding.platformDispatcher.localeTestValue = const Locale('en');
    addTearDown(tester.binding.platformDispatcher.clearLocaleTestValue);

    await tester.pumpWidget(const MyAppScope(child: MyApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Theme settings'));
    await tester.pumpAndSettle();

    expect(find.text('Theme settings'), findsWidgets);
    expect(find.text('Mode'), findsOneWidget);
  });

  testWidgets('dashboard menu opens home page content', (tester) async {
    tester.binding.platformDispatcher.localeTestValue = const Locale('en');
    addTearDown(tester.binding.platformDispatcher.clearLocaleTestValue);

    await tester.pumpWidget(const MyAppScope(child: MyApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Graphic Chart').last);
    await tester.pumpAndSettle();

    expect(find.text('Graphic charter'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.dashboard_customize_outlined));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Graphic charter'), findsNothing);
  });

  testWidgets('account language dropdown disables focus/search on touch', (
    tester,
  ) async {
    tester.binding.platformDispatcher.localeTestValue = const Locale('en');
    addTearDown(tester.binding.platformDispatcher.clearLocaleTestValue);

    await tester.pumpWidget(const MyAppScope(child: MyApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();

    final dropdown = tester.widget<DropdownMenu<String>>(
      find.byType(DropdownMenu<String>),
    );

    expect(dropdown.requestFocusOnTap, false);
    expect(dropdown.enableSearch, false);
  });
}
