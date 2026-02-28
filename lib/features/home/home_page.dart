import 'package:flutter/material.dart';

import '../../shared/widgets/my_hero_section.dart';
import '../../shared/widgets/my_lorem_paragraph.dart';

class HomePage extends StatelessWidget {

    const HomePage({super.key});

    @override
    Widget build(BuildContext context) {

        return ListView(

            children: const [

                MyHeroSection(
                    title: 'Welcome',
                    subtitle: 'Adaptive Flutter Application',
                ),

                MyLoremParagraph(),
            ],
        );
    }
}