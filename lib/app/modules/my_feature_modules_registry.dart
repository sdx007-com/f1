import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';
import '../../features/graphic_charter_page/graphic_charter_page.dart';
import '../../features/test_page/test_page.dart';
import 'my_feature_module.dart';

List<MyFeatureModule> buildMyFeatureModules() {
  return List<MyFeatureModule>.unmodifiable([
    MyFeatureModule(
      id: 'test_page',
      navigationLabel: (context) => context.l10n.destinationTestPage,
      iconOutlined: Icons.looks_one_outlined,
      iconFilled: Icons.looks_one,
      page: const TestPage(),
    ),
    MyFeatureModule(
      id: 'graphic_charter',
      navigationLabel: (context) => context.l10n.destinationGraphicChart,
      iconOutlined: Icons.looks_two_outlined,
      iconFilled: Icons.looks_two,
      page: const GraphicChartPage(),
    ),
  ]);
}
