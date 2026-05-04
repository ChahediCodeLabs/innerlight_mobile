import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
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
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'InnerLight'**
  String get appTitle;

  /// No description provided for @personalityTest.
  ///
  /// In en, this message translates to:
  /// **'Personality Test'**
  String get personalityTest;

  /// No description provided for @intelligenceTest.
  ///
  /// In en, this message translates to:
  /// **'Intelligence Test'**
  String get intelligenceTest;

  /// No description provided for @gameRaven.
  ///
  /// In en, this message translates to:
  /// **'Raven\'s Matrices'**
  String get gameRaven;

  /// No description provided for @gameFluid.
  ///
  /// In en, this message translates to:
  /// **'Fluid Intelligence'**
  String get gameFluid;

  /// No description provided for @gameMemory.
  ///
  /// In en, this message translates to:
  /// **'Digit Span'**
  String get gameMemory;

  /// No description provided for @gameNBack.
  ///
  /// In en, this message translates to:
  /// **'N-Back'**
  String get gameNBack;

  /// No description provided for @intelligenceFocus.
  ///
  /// In en, this message translates to:
  /// **'Intelligence & Focus'**
  String get intelligenceFocus;

  /// No description provided for @discoverInnerArchetypes.
  ///
  /// In en, this message translates to:
  /// **'Discover your inner archetypes'**
  String get discoverInnerArchetypes;

  /// No description provided for @trainCognitiveFaculties.
  ///
  /// In en, this message translates to:
  /// **'Train your cognitive faculties'**
  String get trainCognitiveFaculties;

  /// No description provided for @lockedFor24h.
  ///
  /// In en, this message translates to:
  /// **'Locked for 24h'**
  String get lockedFor24h;

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'QUESTION {current} OF {total}'**
  String questionOf(int current, int total);

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'FINISH'**
  String get finish;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get next;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'CONFIRM'**
  String get confirm;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'START'**
  String get start;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'SUBMIT'**
  String get submit;

  /// No description provided for @dailyChallenge.
  ///
  /// In en, this message translates to:
  /// **'DAILY CHALLENGE'**
  String get dailyChallenge;

  /// No description provided for @iqScore.
  ///
  /// In en, this message translates to:
  /// **'IQ SCORE'**
  String get iqScore;

  /// No description provided for @personalityIndex.
  ///
  /// In en, this message translates to:
  /// **'PERSONALITY INDEX'**
  String get personalityIndex;

  /// No description provided for @intelligenceIndex.
  ///
  /// In en, this message translates to:
  /// **'INTELLIGENCE INDEX'**
  String get intelligenceIndex;

  /// No description provided for @concentrationIndex.
  ///
  /// In en, this message translates to:
  /// **'CONCENTRATION INDEX'**
  String get concentrationIndex;

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'STREAK'**
  String get streak;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'DAYS'**
  String get days;

  /// No description provided for @newAssessmentPrompt.
  ///
  /// In en, this message translates to:
  /// **'Start your journey with a new assessment'**
  String get newAssessmentPrompt;

  /// No description provided for @analysisPending.
  ///
  /// In en, this message translates to:
  /// **'Analysis pending...'**
  String get analysisPending;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;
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
      <String>['ar', 'de', 'en', 'es', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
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
