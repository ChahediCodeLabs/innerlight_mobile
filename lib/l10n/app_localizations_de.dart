// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'InnerLight';

  @override
  String get personalityTest => 'Persönlichkeitstest';

  @override
  String get intelligenceTest => 'Intelligenztest';

  @override
  String get gameRaven => 'Raven-Matrizen';

  @override
  String get gameFluid => 'Fluide Intelligenz';

  @override
  String get gameMemory => 'Zahlenspanne';

  @override
  String get gameNBack => 'N-Back';

  @override
  String get intelligenceFocus => 'Intelligenz & Fokus';

  @override
  String get discoverInnerArchetypes => 'Entdecke deine inneren Archetypen';

  @override
  String get trainCognitiveFaculties =>
      'Trainiere deine kognitiven Fähigkeiten';

  @override
  String get lockedFor24h => 'Für 24h gesperrt';

  @override
  String questionOf(int current, int total) {
    return 'FRAGE $current VON $total';
  }

  @override
  String get finish => 'ABSCHLIESSEN';

  @override
  String get next => 'WEITER';

  @override
  String get confirm => 'BESTÄTIGEN';

  @override
  String get start => 'START';

  @override
  String get submit => 'SENDEN';

  @override
  String get dailyChallenge => 'TÄGLICHE HERAUSFORDERUNG';

  @override
  String get iqScore => 'IQ-SCORE';

  @override
  String get personalityIndex => 'PERSÖNLICHKEITSINDEX';

  @override
  String get intelligenceIndex => 'INTELLIGENZINDEX';

  @override
  String get concentrationIndex => 'KONZENTRATIONSINDEX';

  @override
  String get streak => 'SERIE';

  @override
  String get days => 'TAGE';

  @override
  String get newAssessmentPrompt =>
      'Beginne deine Reise mit einer neuen Bewertung';

  @override
  String get analysisPending => 'Analyse läuft...';

  @override
  String get back => 'Zurück';
}
