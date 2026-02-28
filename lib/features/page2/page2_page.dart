import 'package:flutter/material.dart';

import '../../shared/widgets/my_lorem_paragraph.dart';

class Page2Page extends StatelessWidget {

    const Page2Page({super.key});

    @override
    Widget build(BuildContext context) {

        return const Center(
            child: MyLoremParagraph(),
        );
    }
}