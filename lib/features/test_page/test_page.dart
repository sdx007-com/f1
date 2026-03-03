import 'package:flutter/material.dart';

import '../../shared/widgets/my_lorem_paragraph.dart';

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Test Page',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        const MyLoremParagraph(),
      ],
    );
  }
}
