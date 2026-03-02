import 'package:flutter/material.dart';

import '../../shared/widgets/my_hero_section.dart';
import '../../shared/widgets/my_lorem_paragraph.dart';

class HomePage extends StatelessWidget {

    const HomePage({super.key});

    @override
    Widget build(BuildContext context) {

        return ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
                const MyHeroSection(
                    title: 'Welcome',
                    subtitle: 'Adaptive Flutter Application',
                ),

                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                        'Accueil',
                        style: Theme.of(context).textTheme.headlineMedium,
                    ),
                ),

                const MyLoremParagraph(),
            ],
        );
    }
}