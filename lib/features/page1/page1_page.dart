import 'package:flutter/material.dart';

import '../../shared/widgets/my_lorem_paragraph.dart';

class Page1Page extends StatelessWidget {

    const Page1Page({super.key});

    @override
    Widget build(BuildContext context) {

        return const Center(
            child: MyLoremParagraph(),
        );
    }
}