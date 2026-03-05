import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';
import '../../shared/widgets/my_lorem_paragraph.dart';

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            l10n.testPageTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        const MyLoremParagraph(),
      ],
    );
  }
}
