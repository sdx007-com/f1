import 'package:flutter/material.dart';

import '../../shared/widgets/my_lorem_paragraph.dart';

class Page1Page extends StatelessWidget {

    const Page1Page({super.key});

    @override
    Widget build(BuildContext context) {

        return ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
                Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                        'Page 1',
                        style: Theme.of(context).textTheme.headlineMedium,
                    ),
                ),
                const MyLoremParagraph(),
            ],
        );
    }
}