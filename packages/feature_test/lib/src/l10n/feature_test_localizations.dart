import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'feature_test_localizations_en.dart';
import 'feature_test_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of FeatureTestLocalizations
/// returned by `FeatureTestLocalizations.of(context)`.
///
/// Applications need to include `FeatureTestLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/feature_test_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: FeatureTestLocalizations.localizationsDelegates,
///   supportedLocales: FeatureTestLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the FeatureTestLocalizations.supportedLocales
/// property.
abstract class FeatureTestLocalizations {
  FeatureTestLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static FeatureTestLocalizations? of(BuildContext context) {
    return Localizations.of<FeatureTestLocalizations>(
      context,
      FeatureTestLocalizations,
    );
  }

  static const LocalizationsDelegate<FeatureTestLocalizations> delegate =
      _FeatureTestLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// Navigation destination label for test page.
  ///
  /// In en, this message translates to:
  /// **'Test page'**
  String get destinationTestPage;

  /// Navigation destination label for graphic charter page.
  ///
  /// In en, this message translates to:
  /// **'Graphic Chart'**
  String get destinationGraphicChart;

  /// Title for the test page.
  ///
  /// In en, this message translates to:
  /// **'Test Page'**
  String get testPageTitle;

  /// Title for the graphic charter page.
  ///
  /// In en, this message translates to:
  /// **'Graphic charter'**
  String get graphicCharterPageTitle;

  /// Section title for heading typography samples.
  ///
  /// In en, this message translates to:
  /// **'Headings'**
  String get headings;

  /// Typography specimen label for Display Large.
  ///
  /// In en, this message translates to:
  /// **'Display Large'**
  String get displayLarge;

  /// Typography specimen label for Display Medium.
  ///
  /// In en, this message translates to:
  /// **'Display Medium'**
  String get displayMedium;

  /// Typography specimen label for Headline Large.
  ///
  /// In en, this message translates to:
  /// **'Headline Large'**
  String get headlineLarge;

  /// Typography specimen label for Headline Medium.
  ///
  /// In en, this message translates to:
  /// **'Headline Medium'**
  String get headlineMedium;

  /// Typography specimen label for Title Large.
  ///
  /// In en, this message translates to:
  /// **'Title Large'**
  String get titleLarge;

  /// Typography specimen label for Body Large.
  ///
  /// In en, this message translates to:
  /// **'Body Large'**
  String get bodyLarge;

  /// Section title for spacing preview.
  ///
  /// In en, this message translates to:
  /// **'Spacing'**
  String get spacing;

  /// Text listing the reference spacing scale values.
  ///
  /// In en, this message translates to:
  /// **'Spacing: 4 / 8 / 12 / 16 / 24'**
  String get spacingValues;

  /// Section title for UI element previews.
  ///
  /// In en, this message translates to:
  /// **'Elements'**
  String get elements;

  /// Label for the primary color role.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get primary;

  /// Sample label for the outlined button style.
  ///
  /// In en, this message translates to:
  /// **'Outlined'**
  String get outlined;

  /// Sample label for the text button style.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get textButton;

  /// Input field label used in the preview.
  ///
  /// In en, this message translates to:
  /// **'Input field'**
  String get inputField;

  /// Hint text shown in the sample input field.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum'**
  String get inputHint;

  /// Sample title shown inside a demo card.
  ///
  /// In en, this message translates to:
  /// **'Card title'**
  String get cardTitle;

  /// Sample title shown in a demo ListTile.
  ///
  /// In en, this message translates to:
  /// **'ListTile'**
  String get listTileTitle;

  /// Single-word lorem sample used in typography preview.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum'**
  String get loremWord;

  /// Short lorem sentence used in preview content.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'**
  String get loremShort;

  /// Paragraph text used in feature test page content.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent imperdiet mi sed diam consequat convallis. In eget lectus varius, commodo tortor quis, accumsan ante. Cras et massa eu lacus auctor pretium. Aliquam eu tincidunt mi, pharetra auctor ante. Maecenas in ex viverra, porta nisl sed, dictum ante. Sed vitae velit rhoncus, finibus leo accumsan, eleifend turpis. Nulla facilisi.'**
  String get loremParagraph;
}

class _FeatureTestLocalizationsDelegate
    extends LocalizationsDelegate<FeatureTestLocalizations> {
  const _FeatureTestLocalizationsDelegate();

  @override
  Future<FeatureTestLocalizations> load(Locale locale) {
    return SynchronousFuture<FeatureTestLocalizations>(
      lookupFeatureTestLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_FeatureTestLocalizationsDelegate old) => false;
}

FeatureTestLocalizations lookupFeatureTestLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return FeatureTestLocalizationsEn();
    case 'fr':
      return FeatureTestLocalizationsFr();
  }

  throw FlutterError(
    'FeatureTestLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
