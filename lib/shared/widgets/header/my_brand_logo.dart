import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'my_brand_logo_color_mapper.dart';

class MyBrandLogo extends StatelessWidget {

    final double size;

    const MyBrandLogo({
        super.key,
        this.size = 120,
    });

    @override
    Widget build(BuildContext context) {

        return SizedBox(
            width: size,
            height: size,
            child: SvgPicture.asset(
                'assets/icons/MyBrandLogo.svg',
                fit: BoxFit.contain,
                colorMapper: MyBrandLogoColorMapper(context),
            ),
        );
    }
}