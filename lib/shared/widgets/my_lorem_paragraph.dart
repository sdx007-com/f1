import 'package:flutter/material.dart';

class MyLoremParagraph extends StatelessWidget {

    const MyLoremParagraph({super.key});

    @override
    Widget build(BuildContext context) {

        return const Padding(

            padding: EdgeInsets.all(16),

            child: Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
            ),
        );
    }
}