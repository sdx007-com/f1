// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MainApp());
// }

// class MainApp extends StatelessWidget {
//   const MainApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: Scaffold(
//         body: Center(
//           child: Text('Hello World!'),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/theme/my_theme_controller.dart';
import 'app/navigation/my_navigation_controller.dart';

void main() {

    final themeController = MyThemeController();

    final navigationController =
        MyNavigationController();

    runApp(

        MyApp(

            themeController: themeController,

            navigationController: navigationController,
        ),
    );
}