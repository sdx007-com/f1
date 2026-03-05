import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';

class MyLoremParagraph extends StatelessWidget {
  const MyLoremParagraph({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        context.l10n.loremParagraph,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}
