import 'package:flutter/material.dart';

typedef MyFeatureNavigationLabelBuilder = String Function(BuildContext context);

class MyFeatureModule {
  const MyFeatureModule({
    required this.id,
    required this.navigationLabel,
    required this.iconOutlined,
    required this.iconFilled,
    required this.page,
    this.localizationsDelegates = const <LocalizationsDelegate<dynamic>>[],
  });

  final String id;
  final MyFeatureNavigationLabelBuilder navigationLabel;
  final IconData iconOutlined;
  final IconData iconFilled;
  final Widget page;
  final List<LocalizationsDelegate<dynamic>> localizationsDelegates;
}
