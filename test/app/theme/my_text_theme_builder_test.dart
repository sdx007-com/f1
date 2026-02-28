import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:easy_life/app/theme/my_text_theme_builder.dart';
import 'package:easy_life/app/theme/my_theme_typography.dart';

void main() {

    test('FrenchTouch typography applies fonts', () {

        final base = Typography.material2021().black;

        final textTheme = MyTextThemeBuilder.build(
            MyThemeTypography.frenchTouch,
            base,
        );

        expect(textTheme.bodyMedium?.fontFamily, 'SourceSansPro');
    });
}