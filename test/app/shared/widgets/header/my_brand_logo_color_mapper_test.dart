import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:easy_life/shared/widgets/header/my_brand_logo_color_mapper.dart';

void main() {

    testWidgets('MyBrandLogoColorMapper maps ids according to theme', (tester) async {

        late BuildContext captured;

        await tester.pumpWidget(
            MaterialApp(
                theme: ThemeData(
                    useMaterial3: true,
                    colorScheme: ColorScheme.fromSeed(
                        seedColor: Colors.green,
                        brightness: Brightness.light,
                    ),
                ),
                darkTheme: ThemeData(
                    useMaterial3: true,
                    colorScheme: ColorScheme.fromSeed(
                        seedColor: Colors.green,
                        brightness: Brightness.dark,
                    ),
                ),
                themeMode: ThemeMode.light,
                home: Builder(
                    builder: (context) {
                        captured = context;
                        return const SizedBox.shrink();
                    },
                ),
            ),
        );

        final mapper = MyBrandLogoColorMapper(captured);

        final tree = mapper.substitute(
            'path_tree',
            'path',
            'fill',
            const Color(0xFF000000),
        );

        final e = mapper.substitute(
            'path_E',
            'path',
            'fill',
            const Color(0xFF000000),
        );

        final l = mapper.substitute(
            'path_L',
            'path',
            'fill',
            const Color(0xFF000000),
        );

        expect(tree, Colors.black);
        expect(e, Theme.of(captured).colorScheme.secondary);
        expect(l, Theme.of(captured).colorScheme.primary);
    });

    testWidgets('MyBrandLogoColorMapper sets tree to white in dark mode', (tester) async {

        late BuildContext captured;

        await tester.pumpWidget(
            MaterialApp(
                theme: ThemeData(
                    useMaterial3: true,
                    colorScheme: ColorScheme.fromSeed(
                        seedColor: Colors.green,
                        brightness: Brightness.light,
                    ),
                ),
                darkTheme: ThemeData(
                    useMaterial3: true,
                    colorScheme: ColorScheme.fromSeed(
                        seedColor: Colors.green,
                        brightness: Brightness.dark,
                    ),
                ),
                themeMode: ThemeMode.dark,
                home: Builder(
                    builder: (context) {
                        captured = context;
                        return const SizedBox.shrink();
                    },
                ),
            ),
        );

        final mapper = MyBrandLogoColorMapper(captured);

        final tree = mapper.substitute(
            'path_tree',
            'path',
            'fill',
            const Color(0xFF000000),
        );

        expect(tree, Colors.white);
    });
}