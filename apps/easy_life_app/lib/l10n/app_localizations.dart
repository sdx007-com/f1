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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr')
  ];

  /// Main application title displayed in top-level app chrome.
  ///
  /// In en, this message translates to:
  /// **'Easy Life'**
  String get appTitle;

  /// Welcome title shown on the initial home screen.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcomeTitle;

  /// Welcome subtitle briefly describing the app.
  ///
  /// In en, this message translates to:
  /// **'Adaptive Flutter Application'**
  String get welcomeSubtitle;

  /// Title for the home screen.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// Section label for navigation items.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get navigation;

  /// Navigation destination label for home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get destinationHome;

  /// Title of the theme settings screen.
  ///
  /// In en, this message translates to:
  /// **'Theme settings'**
  String get themeSettings;

  /// Section label for theme mode selection.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get mode;

  /// Option label to follow the system theme.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// Option label to force light theme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// Option label to force dark theme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// Section label for color palette selection.
  ///
  /// In en, this message translates to:
  /// **'Palette'**
  String get palette;

  /// Name of the default Material palette.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get paletteMaterial;

  /// Name of the predefined orange palette.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get paletteOrange;

  /// Name of the predefined lime palette.
  ///
  /// In en, this message translates to:
  /// **'Lime'**
  String get paletteLime;

  /// Name of the user-defined custom palette.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get paletteCustom;

  /// Action label to open the custom color picker.
  ///
  /// In en, this message translates to:
  /// **'Choose a custom color'**
  String get chooseCustomColor;

  /// Label for selecting the primary seed color.
  ///
  /// In en, this message translates to:
  /// **'Primary color'**
  String get primarySeed;

  /// Label for selecting the secondary seed color.
  ///
  /// In en, this message translates to:
  /// **'Secondary color'**
  String get secondarySeed;

  /// Label for selecting the tertiary seed color.
  ///
  /// In en, this message translates to:
  /// **'Tertiary color'**
  String get tertiarySeed;

  /// Section label for typography settings.
  ///
  /// In en, this message translates to:
  /// **'Typography'**
  String get typography;

  /// Option label for default Material typography.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get materialTypography;

  /// Option label for the custom FrenchTouch typography.
  ///
  /// In en, this message translates to:
  /// **'FrenchTouch'**
  String get frenchTouchTypography;

  /// Section title for theme visual previews.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// Demo title displayed on a surface container context.
  ///
  /// In en, this message translates to:
  /// **'Title (onSurface text on Surface Container)'**
  String get previewTitleOnSurfaceContainer;

  /// Demo title displayed directly on the main surface.
  ///
  /// In en, this message translates to:
  /// **'Title (onSurface text on Surface)'**
  String get previewTitleOnSurface;

  /// Generic title label used in preview blocks.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// Descriptive text shown in theme previews.
  ///
  /// In en, this message translates to:
  /// **'This is a preview of the typography and colors.'**
  String get previewDescription;

  /// Label for the primary color role.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get primary;

  /// Label for the secondary color role.
  ///
  /// In en, this message translates to:
  /// **'Secondary'**
  String get secondary;

  /// Label for the tertiary color role.
  ///
  /// In en, this message translates to:
  /// **'Tertiary'**
  String get tertiary;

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

  /// Dialog title for choosing a color.
  ///
  /// In en, this message translates to:
  /// **'Choose a color'**
  String get chooseColor;

  /// Label for the wheel tab in the color picker.
  ///
  /// In en, this message translates to:
  /// **'Wheel'**
  String get wheel;

  /// Section label for language selection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Label for English language option.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Label for French language option.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// Flag emoji used to represent English.
  ///
  /// In en, this message translates to:
  /// **'🇬🇧'**
  String get languageFlagEnglish;

  /// Flag emoji used to represent French.
  ///
  /// In en, this message translates to:
  /// **'🇫🇷'**
  String get languageFlagFrench;

  /// Long lorem paragraph used in content preview blocks.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent imperdiet mi sed diam consequat convallis. In eget lectus varius, commodo tortor quis, accumsan ante. Cras et massa eu lacus auctor pretium. Aliquam eu tincidunt mi, pharetra auctor ante. Maecenas in ex viverra, porta nisl sed, dictum ante. Sed vitae velit rhoncus, finibus leo accumsan, eleifend turpis. Nulla facilisi. Duis a erat dui. Nulla dignissim felis non massa mattis ornare.\n\nSed auctor fermentum ligula sed gravida. Pellentesque euismod mauris eget lorem maximus, nec consequat ex lobortis. Curabitur vel sodales purus, eu mattis dolor. Quisque pharetra ipsum vel felis eleifend laoreet. Maecenas neque lorem, cursus mattis felis ut, volutpat consectetur urna. Nulla sit amet sem sit amet urna faucibus aliquam. Mauris sit amet rhoncus lorem, in placerat tellus. Proin viverra efficitur maximus. Praesent hendrerit leo at bibendum imperdiet. Ut massa justo, facilisis eget ex non, gravida elementum nunc. Praesent finibus erat orci, at viverra lorem auctor et. In at enim malesuada dui ultricies viverra. Nam interdum dui lectus.\n\nMorbi at est posuere, lacinia odio id, malesuada urna. Mauris ac condimentum turpis. Nunc vel luctus eros. Proin ac metus in augue interdum gravida at in purus. Lorem ipsum dolor sit amet, consectetur adipiscing elit. In elementum commodo massa, ut ultrices odio porta sed. Maecenas vulputate porta finibus. Aenean venenatis facilisis luctus.'**
  String get loremParagraph;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'fr': return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
