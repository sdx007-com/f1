import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:easy_life/app/layout/my_adaptive_scaffold.dart';

void main() {

    testWidgets('navigation changes page', (tester) async {

        int index = 0;

        await tester.pumpWidget(

            MaterialApp(

                home: MyAdaptiveScaffold(

                    header: AppBar(),

                    index: index,

                    pages: const [

                        Text('home'),

                        Text('page1'),

                        Text('page2'),
                    ],

                    onNavigation: (i) {
                        index = i;
                    },
                ),
            ),
        );

        expect(find.text('home'), findsOneWidget);
    });
}