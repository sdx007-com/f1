import 'package:flutter/material.dart';

import 'package:feature_test/l10n/feature_test_l10n.dart';

class MyFeatureTestGraphicCharterPage extends StatelessWidget {
  const MyFeatureTestGraphicCharterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              context.featureTestL10n.graphicCharterPageTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
        const Expanded(child: _MyFeatureTestGraphicCharterPreview()),
      ],
    );
  }
}

class _MyFeatureTestGraphicCharterPreview extends StatelessWidget {
  const _MyFeatureTestGraphicCharterPreview();

  @override
  Widget build(BuildContext context) {
    final l10n = context.featureTestL10n;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        _sectionTitle(context, l10n.headings),
        _textSample(
          context,
          l10n.displayLarge,
          Theme.of(context).textTheme.displayLarge,
        ),
        _spacer(12),
        _textSample(
          context,
          l10n.displayMedium,
          Theme.of(context).textTheme.displayMedium,
        ),
        _spacer(12),
        _textSample(
          context,
          l10n.headlineLarge,
          Theme.of(context).textTheme.headlineLarge,
        ),
        _spacer(12),
        _textSample(
          context,
          l10n.headlineMedium,
          Theme.of(context).textTheme.headlineMedium,
        ),
        _spacer(12),
        _textSample(
          context,
          l10n.titleLarge,
          Theme.of(context).textTheme.titleLarge,
        ),
        _spacer(12),
        _textSample(
          context,
          l10n.bodyLarge,
          Theme.of(context).textTheme.bodyLarge,
        ),
        _spacer(24),
        _sectionTitle(context, l10n.spacing),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.spacingValues),
              _spacer(4),
              _spacer(8),
              _spacer(12),
              _spacer(16),
              _spacer(24),
            ],
          ),
        ),
        _spacer(24),
        _sectionTitle(context, l10n.elements),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  FilledButton(onPressed: () {}, child: Text(l10n.primary)),
                  OutlinedButton(onPressed: () {}, child: Text(l10n.outlined)),
                  TextButton(onPressed: () {}, child: Text(l10n.textButton)),
                ],
              ),
              _spacer(16),
              TextField(
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: l10n.inputField,
                  hintText: l10n.inputHint,
                ),
              ),
              _spacer(16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.cardTitle,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      _spacer(8),
                      Text(l10n.loremShort),
                    ],
                  ),
                ),
              ),
              _spacer(16),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(
                  l10n.listTileTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: Text(l10n.loremShort),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
    );
  }

  Widget _textSample(BuildContext context, String label, TextStyle? style) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          _spacer(4),
          Text(context.featureTestL10n.loremWord, style: style),
        ],
      ),
    );
  }

  Widget _spacer(double height) => SizedBox(height: height);
}
