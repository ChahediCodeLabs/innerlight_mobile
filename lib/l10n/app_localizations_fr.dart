// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'InnerLight';

  @override
  String get personalityTest => 'Test de Personnalité';

  @override
  String get intelligenceTest => 'Test d\'Intelligence';

  @override
  String get gameRaven => 'Matrices de Raven';

  @override
  String get gameFluid => 'Intelligence Fluide';

  @override
  String get gameMemory => 'Séquence de Chiffres';

  @override
  String get gameNBack => 'N-Back';

  @override
  String get intelligenceFocus => 'Intelligence et Concentration';

  @override
  String get discoverInnerArchetypes => 'Découvrez vos archétypes intérieurs';

  @override
  String get trainCognitiveFaculties => 'Entraînez vos facultés cognitives';

  @override
  String get lockedFor24h => 'Verrouillé pour 24h';

  @override
  String questionOf(int current, int total) {
    return 'QUESTION $current SUR $total';
  }

  @override
  String get finish => 'TERMINER';

  @override
  String get next => 'SUIVANT';

  @override
  String get confirm => 'CONFIRMER';

  @override
  String get start => 'COMMENCER';

  @override
  String get submit => 'SOUMETTRE';

  @override
  String get dailyChallenge => 'DÉFI QUOTIDIEN';

  @override
  String get iqScore => 'SCORE QI';

  @override
  String get personalityIndex => 'INDICE DE PERSONNALITÉ';

  @override
  String get intelligenceIndex => 'INDICE D\'INTELLIGENCE';

  @override
  String get concentrationIndex => 'INDICE DE CONCENTRATION';

  @override
  String get streak => 'SÉRIE';

  @override
  String get days => 'JOURS';

  @override
  String get newAssessmentPrompt =>
      'Commencez votre voyage par une nouvelle évaluation';

  @override
  String get analysisPending => 'Analyse en cours...';

  @override
  String get back => 'Retour';
}
