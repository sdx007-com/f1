import 'package:easy_life/app/theme/my_theme_controller.dart';
import 'package:easy_life/app/theme/my_theme_mode_setting.dart';
import 'package:easy_life/shared/widgets/header/my_theme_mode_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('system mode follows dark platform brightness', (tester) async {
    final controller = MyThemeController();

    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(platformBrightness: Brightness.dark),
          child: Scaffold(
            body: MyThemeModeSwitch(controller: controller),
          ),
        ),
      ),
    );

    final switchWidget = tester.widget<Switch>(find.byType(Switch));
    expect(controller.config.mode, MyThemeModeSetting.system);
    expect(switchWidget.value, true);
  });

  testWidgets('system mode follows light platform brightness', (tester) async {
    final controller = MyThemeController();

    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(),
          child: Scaffold(
            body: MyThemeModeSwitch(controller: controller),
          ),
        ),
      ),
    );

    final switchWidget = tester.widget<Switch>(find.byType(Switch));
    expect(controller.config.mode, MyThemeModeSetting.system);
    expect(switchWidget.value, false);
  });

  testWidgets('toggle from system/light sets dark mode', (tester) async {
    final controller = MyThemeController();

    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(),
          child: Scaffold(
            body: MyThemeModeSwitch(controller: controller),
          ),
        ),
      ),
    );

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    final switchWidget = tester.widget<Switch>(find.byType(Switch));
    expect(controller.config.mode, MyThemeModeSetting.dark);
    expect(switchWidget.value, true);
  });

  testWidgets('toggle from dark sets light mode', (tester) async {
    final controller = MyThemeController();
    controller.setMode(MyThemeModeSetting.dark);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: SizedBox.shrink()),
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MyThemeModeSwitch(controller: controller),
        ),
      ),
    );

    expect(controller.config.mode, MyThemeModeSetting.dark);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    final switchWidget = tester.widget<Switch>(find.byType(Switch));
    expect(controller.config.mode, MyThemeModeSetting.light);
    expect(switchWidget.value, false);
  });
}
