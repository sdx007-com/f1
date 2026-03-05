import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';
import 'my_graphic_charter_preview.dart';

class GraphicChartPage extends StatelessWidget {
  const GraphicChartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              context.l10n.graphicCharterPageTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),

        const Expanded(child: MyGraphicCharterPreview()),
      ],
    );
  }
}
