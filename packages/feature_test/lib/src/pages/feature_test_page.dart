import 'package:flutter/material.dart';

import '../l10n/feature_test_localizations.dart';

class FeatureTestPage extends StatelessWidget {
  const FeatureTestPage({super.key});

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
        const _FeatureLoremParagraph(),
      ],
    );
  }
}

class _FeatureLoremParagraph extends StatelessWidget {
  const _FeatureLoremParagraph();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        context.featureTestL10n.loremParagraph,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}
