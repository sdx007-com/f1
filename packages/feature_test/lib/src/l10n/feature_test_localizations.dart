import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class FeatureTestLocalizations {
  const FeatureTestLocalizations(this.localeName);

  static const LocalizationsDelegate<FeatureTestLocalizations> delegate =
      _FeatureTestLocalizationsDelegate();

  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  final String localeName;

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'destinationTestPage': 'Test page',
      'destinationGraphicChart': 'Graphic Chart',
      'testPageTitle': 'Test Page',
      'graphicCharterPageTitle': 'Graphic charter',
      'headings': 'Headings',
      'displayLarge': 'Display Large',
      'displayMedium': 'Display Medium',
      'headlineLarge': 'Headline Large',
      'headlineMedium': 'Headline Medium',
      'titleLarge': 'Title Large',
      'bodyLarge': 'Body Large',
      'spacing': 'Spacing',
      'spacingValues': 'Spacing: 4 / 8 / 12 / 16 / 24',
      'elements': 'Elements',
      'primary': 'Primary',
      'outlined': 'Outlined',
      'textButton': 'Text',
      'inputField': 'Input field',
      'inputHint': 'Lorem ipsum',
      'cardTitle': 'Card title',
      'listTileTitle': 'ListTile',
      'loremWord': 'Lorem ipsum',
      'loremShort': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      'loremParagraph':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent imperdiet mi sed diam consequat convallis. In eget lectus varius, commodo tortor quis, accumsan ante. Cras et massa eu lacus auctor pretium. Aliquam eu tincidunt mi, pharetra auctor ante. Maecenas in ex viverra, porta nisl sed, dictum ante. Sed vitae velit rhoncus, finibus leo accumsan, eleifend turpis. Nulla facilisi.',
    },
    'fr': {
      'destinationTestPage': 'Page de test',
      'destinationGraphicChart': 'Charte graphique',
      'testPageTitle': 'Page de test',
      'graphicCharterPageTitle': 'Charte graphique',
      'headings': 'Titres',
      'displayLarge': 'Affichage grand',
      'displayMedium': 'Affichage moyen',
      'headlineLarge': 'En-tete grand',
      'headlineMedium': 'En-tete moyen',
      'titleLarge': 'Grand titre',
      'bodyLarge': 'Corps grand',
      'spacing': 'Espacements',
      'spacingValues': 'Espacements: 4 / 8 / 12 / 16 / 24',
      'elements': 'Elements',
      'primary': 'Primaire',
      'outlined': 'Contour',
      'textButton': 'Texte',
      'inputField': 'Champ de saisie',
      'inputHint': 'Lorem ipsum',
      'cardTitle': 'Titre de carte',
      'listTileTitle': 'ListTile',
      'loremWord': 'Lorem ipsum',
      'loremShort': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      'loremParagraph':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent imperdiet mi sed diam consequat convallis. In eget lectus varius, commodo tortor quis, accumsan ante. Cras et massa eu lacus auctor pretium. Aliquam eu tincidunt mi, pharetra auctor ante. Maecenas in ex viverra, porta nisl sed, dictum ante. Sed vitae velit rhoncus, finibus leo accumsan, eleifend turpis. Nulla facilisi.',
    },
  };

  static FeatureTestLocalizations of(BuildContext context) {
    final localizations = Localizations.of<FeatureTestLocalizations>(
      context,
      FeatureTestLocalizations,
    );
    assert(
      localizations != null,
      'FeatureTestLocalizations not found in widget tree.',
    );

    return localizations!;
  }

  String _value(String key) {
    return _localizedValues[localeName]?[key] ?? _localizedValues['en']![key]!;
  }

  String get destinationTestPage => _value('destinationTestPage');
  String get destinationGraphicChart => _value('destinationGraphicChart');
  String get testPageTitle => _value('testPageTitle');
  String get graphicCharterPageTitle => _value('graphicCharterPageTitle');
  String get headings => _value('headings');
  String get displayLarge => _value('displayLarge');
  String get displayMedium => _value('displayMedium');
  String get headlineLarge => _value('headlineLarge');
  String get headlineMedium => _value('headlineMedium');
  String get titleLarge => _value('titleLarge');
  String get bodyLarge => _value('bodyLarge');
  String get spacing => _value('spacing');
  String get spacingValues => _value('spacingValues');
  String get elements => _value('elements');
  String get primary => _value('primary');
  String get outlined => _value('outlined');
  String get textButton => _value('textButton');
  String get inputField => _value('inputField');
  String get inputHint => _value('inputHint');
  String get cardTitle => _value('cardTitle');
  String get listTileTitle => _value('listTileTitle');
  String get loremWord => _value('loremWord');
  String get loremShort => _value('loremShort');
  String get loremParagraph => _value('loremParagraph');
}

class _FeatureTestLocalizationsDelegate
    extends LocalizationsDelegate<FeatureTestLocalizations> {
  const _FeatureTestLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return FeatureTestLocalizations.supportedLocales
        .map((value) => value.languageCode)
        .contains(locale.languageCode);
  }

  @override
  Future<FeatureTestLocalizations> load(Locale locale) {
    final languageCode = isSupported(locale) ? locale.languageCode : 'en';
    return SynchronousFuture<FeatureTestLocalizations>(
      FeatureTestLocalizations(languageCode),
    );
  }

  @override
  bool shouldReload(_FeatureTestLocalizationsDelegate old) => false;
}

extension FeatureTestLocalizationsBuildContext on BuildContext {
  FeatureTestLocalizations get featureTestL10n {
    return FeatureTestLocalizations.of(this);
  }
}
