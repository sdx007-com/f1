import 'package:flutter/material.dart';

class MyGraphicCharterPreview extends StatelessWidget {

    const MyGraphicCharterPreview({super.key});

    static const String loremShort =
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit.';

    @override
    Widget build(BuildContext context) {

        return ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [

                _sectionTitle(context, 'Headings'),

                _textSample(context, 'Display Large', Theme.of(context).textTheme.displayLarge),
                _spacer(12),
                _textSample(context, 'Display Medium', Theme.of(context).textTheme.displayMedium),
                _spacer(12),
                _textSample(context, 'Headline Large', Theme.of(context).textTheme.headlineLarge),
                _spacer(12),
                _textSample(context, 'Headline Medium', Theme.of(context).textTheme.headlineMedium),
                _spacer(12),
                _textSample(context, 'Title Large', Theme.of(context).textTheme.titleLarge),
                _spacer(12),
                _textSample(context, 'Body Large', Theme.of(context).textTheme.bodyLarge),
                _spacer(24),

                _sectionTitle(context, 'Spacing'),

                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            const Text('Espacements: 4 / 8 / 12 / 16 / 24'),
                            _spacer(4),
                            _spacer(8),
                            _spacer(12),
                            _spacer(16),
                            _spacer(24),
                        ],
                    ),
                ),

                _spacer(24),

                _sectionTitle(context, 'Elements'),

                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                            Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: [
                                    FilledButton(
                                        onPressed: () {},
                                        child: const Text('Primary'),
                                    ),
                                    OutlinedButton(
                                        onPressed: () {},
                                        child: const Text('Outlined'),
                                    ),
                                    TextButton(
                                        onPressed: () {},
                                        child: const Text('Text'),
                                    ),
                                ],
                            ),

                            _spacer(16),

                            const TextField(
                                decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    labelText: 'Champ de saisie',
                                    hintText: 'Lorem ipsum',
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
                                                'Card title',
                                                style: Theme.of(context).textTheme.titleMedium,
                                            ),
                                            _spacer(8),
                                            const Text(loremShort),
                                        ],
                                    ),
                                ),
                            ),

                            _spacer(16),

                            ListTile(
                                leading: const Icon(Icons.info_outline),
                                title: Text(
                                    'ListTile',
                                    style: Theme.of(context).textTheme.titleMedium,
                                ),
                                subtitle: const Text(loremShort),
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
            child: Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
            ),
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
                    Text('Lorem ipsum', style: style),
                ],
            ),
        );
    }

    Widget _spacer(double height) => SizedBox(height: height);
}