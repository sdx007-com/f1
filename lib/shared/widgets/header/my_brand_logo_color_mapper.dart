import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyBrandLogoColorMapper extends ColorMapper {

    final BuildContext context;

    const MyBrandLogoColorMapper(this.context);

    @override
    Color substitute(
        String? id,
        String elementName,
        String attributeName,
        Color color,
    ) {

        final theme = Theme.of(context);

        switch (id) {

            case 'path_tree':
                return theme.brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black;

            case 'path_E':
                return theme.colorScheme.secondary;

            case 'path_L':
                return theme.colorScheme.primary;

            default:
                return color;
        }
    }
}