import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:easy_life/app/theme/my_color_scheme_builder.dart';
import 'package:easy_life/app/theme/my_theme_palette.dart';

void main() {

    group('MyColorSchemeBuilder', () {

        test('material palette generates scheme', () {

            final scheme = MyColorSchemeBuilder.build(
                MyThemePalette.material,
                Brightness.light,
            );

            expect(scheme.brightness, Brightness.light);
        });

        test('orange palette generates scheme', () {

            final scheme = MyColorSchemeBuilder.build(
                MyThemePalette.orange,
                Brightness.dark,
            );

            expect(scheme.brightness, Brightness.dark);
        });
    });
}