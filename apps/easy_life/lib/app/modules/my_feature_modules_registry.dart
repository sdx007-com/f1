import 'package:feature_test/feature_test.dart';
import 'package:flutter/material.dart';

import 'my_feature_module.dart';

List<MyFeatureModule> buildMyFeatureModules() {
  return List<MyFeatureModule>.unmodifiable([
    MyFeatureModule(
      id: 'test_page',
      navigationLabel: (context) => context.featureTestL10n.destinationTestPage,
      iconOutlined: Icons.looks_one_outlined,
      iconFilled: Icons.looks_one,
      page: const MyFeatureTestPage(),
      localizationsDelegates: const [FeatureTestLocalizations.delegate],
    ),
    MyFeatureModule(
      id: 'graphic_charter',
      navigationLabel: (context) =>
          context.featureTestL10n.destinationGraphicChart,
      iconOutlined: Icons.looks_two_outlined,
      iconFilled: Icons.looks_two,
      page: const MyFeatureTestGraphicCharterPage(),
      localizationsDelegates: const [FeatureTestLocalizations.delegate],
    ),
  ]);
}
