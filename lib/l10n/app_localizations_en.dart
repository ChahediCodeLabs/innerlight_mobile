// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'InnerLight';

  @override
  String get personalityTest => 'Personality Test';

  @override
  String get intelligenceTest => 'Intelligence Test';

  @override
  String get gameRaven => 'Raven\'s Matrices';

  @override
  String get gameFluid => 'Fluid Intelligence';

  @override
  String get gameMemory => 'Digit Span';

  @override
  String get gameNBack => 'N-Back';

  @override
  String get intelligenceFocus => 'Intelligence & Focus';

  @override
  String get discoverInnerArchetypes => 'Discover your inner archetypes';

  @override
  String get trainCognitiveFaculties => 'Train your cognitive faculties';

  @override
  String get lockedFor24h => 'Locked for 24h';

  @override
  String questionOf(int current, int total) {
    return 'QUESTION $current OF $total';
  }

  @override
  String get finish => 'FINISH';

  @override
  String get next => 'NEXT';

  @override
  String get confirm => 'CONFIRM';

  @override
  String get start => 'START';

  @override
  String get submit => 'SUBMIT';

  @override
  String get dailyChallenge => 'DAILY CHALLENGE';

  @override
  String get iqScore => 'IQ SCORE';

  @override
  String get personalityIndex => 'PERSONALITY INDEX';

  @override
  String get intelligenceIndex => 'INTELLIGENCE INDEX';

  @override
  String get concentrationIndex => 'CONCENTRATION INDEX';

  @override
  String get streak => 'STREAK';

  @override
  String get days => 'DAYS';

  @override
  String get newAssessmentPrompt => 'Start your journey with a new assessment';

  @override
  String get analysisPending => 'Analysis pending...';

  @override
  String get back => 'Back';
}
