import 'package:flutter/material.dart';

import 'app/my_app.dart';
import 'core/di/my_app_scope.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyAppScope(child: MyApp()));
}
