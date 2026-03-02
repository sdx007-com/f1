import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:easy_life/app/layout/my_adaptive_scaffold.dart';

void main() {

    testWidgets('navigation changes selected index (bottom navigation)', (tester) async {

        await tester.pumpWidget(
            const MaterialApp(
                home: _Host(),
            ),
        );

        expect(find.text('home'), findsOneWidget);

        await tester.tap(find.text('Page 1'));
        await tester.pumpAndSettle();

        expect(find.text('page1'), findsOneWidget);

        await tester.tap(find.text('Page 2'));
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
            header: AppBar(),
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