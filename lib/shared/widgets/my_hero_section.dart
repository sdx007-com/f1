import 'package:flutter/material.dart';

class MyHeroSection extends StatelessWidget {

    final String title;

    final String subtitle;

    const MyHeroSection({

        super.key,

        required this.title,

        required this.subtitle,
    });

    @override
    Widget build(BuildContext context) {

        return Padding(

            padding: const EdgeInsets.all(32),

            child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                    Text(
                        title,
                        style: Theme.of(context).textTheme.displayLarge,
                    ),

                    const SizedBox(height: 16),

                    Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodyLarge,
                    ),
                ],
            ),
        );
    }
}