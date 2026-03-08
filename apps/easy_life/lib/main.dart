import 'package:flutter/material.dart';

import 'app/app.dart';
import 'core/di/app_scope.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const AppScope(child: MyApp()));
}
