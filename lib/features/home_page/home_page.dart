import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';
import '../../shared/widgets/my_hero_section.dart';
import '../../shared/widgets/my_lorem_paragraph.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        MyHeroSection(
          title: l10n.welcomeTitle,
          subtitle: l10n.welcomeSubtitle,
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            l10n.homeTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),

        const MyLoremParagraph(),
      ],
    );
  }
}
