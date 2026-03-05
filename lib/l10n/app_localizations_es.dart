// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'InnerLight';

  @override
  String get personalityTest => 'Test de Personalidad';

  @override
  String get intelligenceTest => 'Test de Inteligencia';

  @override
  String get gameRaven => 'Matrices de Raven';

  @override
  String get gameFluid => 'Inteligencia Fluida';

  @override
  String get gameMemory => 'Retención de Dígitos';

  @override
  String get gameNBack => 'N-Back';

  @override
  String get intelligenceFocus => 'Inteligencia y Enfoque';

  @override
  String get discoverInnerArchetypes => 'Descubre tus arquetipos internos';

  @override
  String get trainCognitiveFaculties => 'Entrena tus facultades cognitivas';

  @override
  String get lockedFor24h => 'Bloqueado por 24h';

  @override
  String questionOf(int current, int total) {
    return 'PREGUNTA $current DE $total';
  }

  @override
  String get finish => 'FINALIZAR';

  @override
  String get next => 'SIGUIENTE';

  @override
  String get confirm => 'CONFIRMAR';

  @override
  String get start => 'EMPEZAR';

  @override
  String get submit => 'ENVIAR';

  @override
  String get dailyChallenge => 'DESAFÍO DIARIO';

  @override
  String get iqScore => 'PUNTUACIÓN CI';

  @override
  String get personalityIndex => 'ÍNDICE DE PERSONALIDAD';

  @override
  String get intelligenceIndex => 'ÍNDICE DE INTELIGENCIA';

  @override
  String get concentrationIndex => 'ÍNDICE DE CONCENTRACIÓN';

  @override
  String get streak => 'RACHA';

  @override
  String get days => 'DÍAS';

  @override
  String get newAssessmentPrompt =>
      'Comienza tu viaje con una nueva evaluación';

  @override
  String get analysisPending => 'Análisis pendiente...';

  @override
  String get back => 'Atrás';
}
