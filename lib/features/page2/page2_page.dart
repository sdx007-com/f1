import 'package:flutter/material.dart';

import 'my_graphic_charter_preview.dart';

class Page2Page extends StatelessWidget {

    const Page2Page({super.key});

    @override
    Widget build(BuildContext context) {

        return Column(
            children: [

                Padding(
                    padding: const EdgeInsets.all(16),
                    child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                            'Charte graphique',
                            style: Theme.of(context).textTheme.headlineMedium,
                        ),
                    ),
                ),

                const Expanded(
                    child: MyGraphicCharterPreview(),
                ),
            ],
        );
    }
}