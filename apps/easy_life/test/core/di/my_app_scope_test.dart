import 'package:easy_life/core/di/my_app_scope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('MyAppScope exposes controllers', (tester) async {
    late final MyAppScopeData captured;

    await tester.pumpWidget(
      const MyAppScope(child: MaterialApp(home: _Reader())),
    );

    captured = _ReaderState.captured!;

    expect(captured.themeController, isNotNull);
    expect(captured.navigationController, isNotNull);
    expect(captured.localeController, isNotNull);
  });
}

class _Reader extends StatefulWidget {
  const _Reader();

  @override
  State<_Reader> createState() => _ReaderState();
}

class _ReaderState extends State<_Reader> {
  static MyAppScopeData? captured;

  @override
  Widget build(BuildContext context) {
    captured = MyAppScope.of(context);

    return const SizedBox.shrink();
  }
}
