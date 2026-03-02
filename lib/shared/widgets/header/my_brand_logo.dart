import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'my_brand_logo_color_mapper.dart';

class MyBrandLogo extends StatelessWidget {

    const MyBrandLogo({
        super.key,
        this.size = 120,
    });

    final double size;

    @override
    Widget build(BuildContext context) {

        return SizedBox(
            width: size,
            height: size,
            child: SvgPicture.asset(
                'assets/icons/MyBrandLogo.svg',
                colorMapper: MyBrandLogoColorMapper(context),
            ),
        );
    }
}