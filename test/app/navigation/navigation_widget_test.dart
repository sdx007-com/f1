import 'package:easy_life/app/layout/my_adaptive_scaffold.dart';
import 'package:easy_life/app/locale/my_locale_controller.dart';
import 'package:easy_life/core/di/app_scope.dart';
import 'package:easy_life/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('navigation changes selected index (bottom navigation)', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: MyLocaleController.supportedLocales,
        home: AppScope(child: _Host()),
      ),
    );

    expect(find.text('home'), findsOneWidget);

    await tester.tap(find.text('Test page'));
    await tester.pumpAndSettle();

    expect(find.text('page1'), findsOneWidget);

    await tester.tap(find.text('Graphic Chart'));
    await tester.pumpAndSettle();

    expect(find.text('page2'), findsOneWidget);
  });
}

class _Host extends StatefulWidget {
  const _Host();

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return MyAdaptiveScaffold(
      index: index,
      pages: const [
        Center(child: Text('home')),
        Center(child: Text('page1')),
        Center(child: Text('page2')),
      ],
      onNavigation: (i) {
        setState(() {
          index = i;
        });
      },
    );
  }
}
