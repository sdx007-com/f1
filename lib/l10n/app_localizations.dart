import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Easy Life'**
  String get appTitle;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adaptive Flutter Application'**
  String get welcomeSubtitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @testPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Test Page'**
  String get testPageTitle;

  /// No description provided for @graphicCharterPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Graphic charter'**
  String get graphicCharterPageTitle;

  /// No description provided for @navigation.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get navigation;

  /// No description provided for @destinationHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get destinationHome;

  /// No description provided for @destinationTestPage.
  ///
  /// In en, this message translates to:
  /// **'Test page'**
  String get destinationTestPage;

  /// No description provided for @destinationGraphicChart.
  ///
  /// In en, this message translates to:
  /// **'Graphic Chart'**
  String get destinationGraphicChart;

  /// No description provided for @themeSettings.
  ///
  /// In en, this message translates to:
  /// **'Theme settings'**
  String get themeSettings;

  /// No description provided for @mode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get mode;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @palette.
  ///
  /// In en, this message translates to:
  /// **'Palette'**
  String get palette;

  /// No description provided for @paletteMaterial.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get paletteMaterial;

  /// No description provided for @paletteOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get paletteOrange;

  /// No description provided for @paletteLime.
  ///
  /// In en, this message translates to:
  /// **'Lime'**
  String get paletteLime;

  /// No description provided for @paletteCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get paletteCustom;

  /// No description provided for @chooseCustomColor.
  ///
  /// In en, this message translates to:
  /// **'Choose a custom color'**
  String get chooseCustomColor;

  /// No description provided for @primarySeed.
  ///
  /// In en, this message translates to:
  /// **'Primary color'**
  String get primarySeed;

  /// No description provided for @secondarySeed.
  ///
  /// In en, this message translates to:
  /// **'Secondary color'**
  String get secondarySeed;

  /// No description provided for @tertiarySeed.
  ///
  /// In en, this message translates to:
  /// **'Tertiary color'**
  String get tertiarySeed;

  /// No description provided for @typography.
  ///
  /// In en, this message translates to:
  /// **'Typography'**
  String get typography;

  /// No description provided for @materialTypography.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get materialTypography;

  /// No description provided for @frenchTouchTypography.
  ///
  /// In en, this message translates to:
  /// **'FrenchTouch'**
  String get frenchTouchTypography;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @previewTitleOnSurfaceContainer.
  ///
  /// In en, this message translates to:
  /// **'Title (onSurface text on Surface Container)'**
  String get previewTitleOnSurfaceContainer;

  /// No description provided for @previewTitleOnSurface.
  ///
  /// In en, this message translates to:
  /// **'Title (onSurface text on Surface)'**
  String get previewTitleOnSurface;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @previewDescription.
  ///
  /// In en, this message translates to:
  /// **'This is a preview of the typography and colors.'**
  String get previewDescription;

  /// No description provided for @primary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get primary;

  /// No description provided for @secondary.
  ///
  /// In en, this message translates to:
  /// **'Secondary'**
  String get secondary;

  /// No description provided for @tertiary.
  ///
  /// In en, this message translates to:
  /// **'Tertiary'**
  String get tertiary;

  /// No description provided for @outlined.
  ///
  /// In en, this message translates to:
  /// **'Outlined'**
  String get outlined;

  /// No description provided for @textButton.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get textButton;

  /// No description provided for @chooseColor.
  ///
  /// In en, this message translates to:
  /// **'Choose a color'**
  String get chooseColor;

  /// No description provided for @wheel.
  ///
  /// In en, this message translates to:
  /// **'Wheel'**
  String get wheel;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageFlagEnglish.
  ///
  /// In en, this message translates to:
  /// **'🇬🇧'**
  String get languageFlagEnglish;

  /// No description provided for @languageFlagFrench.
  ///
  /// In en, this message translates to:
  /// **'🇫🇷'**
  String get languageFlagFrench;

  /// No description provided for @headings.
  ///
  /// In en, this message translates to:
  /// **'Headings'**
  String get headings;

  /// No description provided for @displayLarge.
  ///
  /// In en, this message translates to:
  /// **'Display Large'**
  String get displayLarge;

  /// No description provided for @displayMedium.
  ///
  /// In en, this message translates to:
  /// **'Display Medium'**
  String get displayMedium;

  /// No description provided for @headlineLarge.
  ///
  /// In en, this message translates to:
  /// **'Headline Large'**
  String get headlineLarge;

  /// No description provided for @headlineMedium.
  ///
  /// In en, this message translates to:
  /// **'Headline Medium'**
  String get headlineMedium;

  /// No description provided for @titleLarge.
  ///
  /// In en, this message translates to:
  /// **'Title Large'**
  String get titleLarge;

  /// No description provided for @bodyLarge.
  ///
  /// In en, this message translates to:
  /// **'Body Large'**
  String get bodyLarge;

  /// No description provided for @spacing.
  ///
  /// In en, this message translates to:
  /// **'Spacing'**
  String get spacing;

  /// No description provided for @spacingValues.
  ///
  /// In en, this message translates to:
  /// **'Spacing: 4 / 8 / 12 / 16 / 24'**
  String get spacingValues;

  /// No description provided for @elements.
  ///
  /// In en, this message translates to:
  /// **'Elements'**
  String get elements;

  /// No description provided for @inputField.
  ///
  /// In en, this message translates to:
  /// **'Input field'**
  String get inputField;

  /// No description provided for @inputHint.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum'**
  String get inputHint;

  /// No description provided for @cardTitle.
  ///
  /// In en, this message translates to:
  /// **'Card title'**
  String get cardTitle;

  /// No description provided for @listTileTitle.
  ///
  /// In en, this message translates to:
  /// **'ListTile'**
  String get listTileTitle;

  /// No description provided for @loremWord.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum'**
  String get loremWord;

  /// No description provided for @loremShort.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet, consectetur adipiscing elit.'**
  String get loremShort;

  /// No description provided for @loremParagraph.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent imperdiet mi sed diam consequat convallis. In eget lectus varius, commodo tortor quis, accumsan ante. Cras et massa eu lacus auctor pretium. Aliquam eu tincidunt mi, pharetra auctor ante. Maecenas in ex viverra, porta nisl sed, dictum ante. Sed vitae velit rhoncus, finibus leo accumsan, eleifend turpis. Nulla facilisi. Duis a erat dui. Nulla dignissim felis non massa mattis ornare.\n\nSed auctor fermentum ligula sed gravida. Pellentesque euismod mauris eget lorem maximus, nec consequat ex lobortis. Curabitur vel sodales purus, eu mattis dolor. Quisque pharetra ipsum vel felis eleifend laoreet. Maecenas neque lorem, cursus mattis felis ut, volutpat consectetur urna. Nulla sit amet sem sit amet urna faucibus aliquam. Mauris sit amet rhoncus lorem, in placerat tellus. Proin viverra efficitur maximus. Praesent hendrerit leo at bibendum imperdiet. Ut massa justo, facilisis eget ex non, gravida elementum nunc. Praesent finibus erat orci, at viverra lorem auctor et. In at enim malesuada dui ultricies viverra. Nam interdum dui lectus.\n\nMorbi at est posuere, lacinia odio id, malesuada urna. Mauris ac condimentum turpis. Nunc vel luctus eros. Proin ac metus in augue interdum gravida at in purus. Lorem ipsum dolor sit amet, consectetur adipiscing elit. In elementum commodo massa, ut ultrices odio porta sed. Maecenas vulputate porta finibus. Aenean venenatis facilisis luctus.'**
  String get loremParagraph;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
