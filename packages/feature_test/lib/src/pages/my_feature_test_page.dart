import 'package:flutter/material.dart';
import 'package:shared_ui/shared_ui.dart';

import 'package:feature_test/l10n/feature_test_l10n.dart';

class MyFeatureTestPage extends StatelessWidget {
  const MyFeatureTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.featureTestL10n;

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
