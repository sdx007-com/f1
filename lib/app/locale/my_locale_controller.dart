import 'package:flutter/material.dart';

class MyLocaleController extends ChangeNotifier {
  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('fr'),
  ];

  Locale? _locale;

  Locale? get locale => _locale;

  void setLocale(Locale locale) {
    final supported = supportedLocales.any(
      (value) => value.languageCode == locale.languageCode,
    );
    if (!supported) {
      return;
    }

    if (_locale?.languageCode == locale.languageCode) {
      return;
    }

    _locale = Locale(locale.languageCode);
    notifyListeners();
  }
}
