// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'InnerLight';

  @override
  String get personalityTest => 'اختبار الشخصية';

  @override
  String get intelligenceTest => 'اختبار الذكاء';

  @override
  String get gameRaven => 'مصفوفات رافن';

  @override
  String get gameFluid => 'الذكاء السائل';

  @override
  String get gameMemory => 'مدى الأرقام';

  @override
  String get gameNBack => 'ن-باك (N-Back)';

  @override
  String get intelligenceFocus => 'الذكاء والتركيز';

  @override
  String get discoverInnerArchetypes => 'اكتشف أنماطك الداخلية';

  @override
  String get trainCognitiveFaculties => 'درب قدراتك المعرفية';

  @override
  String get lockedFor24h => 'مغلق لمدة 24 ساعة';

  @override
  String questionOf(int current, int total) {
    return 'السؤال $current من $total';
  }

  @override
  String get finish => 'إنهاء';

  @override
  String get next => 'التالي';

  @override
  String get confirm => 'تأكيد';

  @override
  String get start => 'ابدأ';

  @override
  String get submit => 'إرسال';

  @override
  String get dailyChallenge => 'التحدي اليومي';

  @override
  String get iqScore => 'درجة الذكاء';

  @override
  String get personalityIndex => 'مؤشر الشخصية';

  @override
  String get intelligenceIndex => 'مؤشر الذكاء';

  @override
  String get concentrationIndex => 'مؤشر التركيز';

  @override
  String get streak => 'سلسلة الانتصارات';

  @override
  String get days => 'أيام';

  @override
  String get newAssessmentPrompt => 'ابدأ رحلتك بتقييم جديد';

  @override
  String get analysisPending => 'التحليل قيد الانتظار...';

  @override
  String get back => 'رجوع';
}
