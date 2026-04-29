import 'package:flutter/material.dart';

class AppLocaleScope extends InheritedNotifier<ValueNotifier<Locale>> {
  const AppLocaleScope({
    super.key,
    required ValueNotifier<Locale> notifier,
    required super.child,
  }) : super(notifier: notifier);

  static ValueNotifier<Locale> notifierOf(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppLocaleScope>();
    assert(scope != null, 'AppLocaleScope not found in context');
    return scope!.notifier!;
  }

  static Locale localeOf(BuildContext context) => notifierOf(context).value;

  static void toggleLocale(BuildContext context) {
    final notifier = notifierOf(context);
    notifier.value = notifier.value.languageCode == 'ar'
        ? const Locale('en')
        : const Locale('ar');
  }
}

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations of(BuildContext context) {
    return AppLocalizations(AppLocaleScope.localeOf(context));
  }

  bool get isArabic => locale.languageCode == 'ar';

  String t(String key) {
    final value = (isArabic ? _ar : _en)[key];
    return value ?? key;
  }

  String questionTitle(String id, String fallback) {
    if (!isArabic) return fallback;
    return _arQuestionsTitle[id] ?? fallback;
  }

  String questionSubtitle(String id, String? fallback) {
    if (!isArabic) return fallback ?? '';
    return _arQuestionsSubtitle[id] ?? fallback ?? '';
  }

  String questionOption(String questionId, String option) {
    if (!isArabic) return option;
    return _arQuestionOptions[questionId]?[option] ?? option;
  }
}

class LanguageSwitcherButton extends StatelessWidget {
  const LanguageSwitcherButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = AppLocalizations.of(context).isArabic;
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Color(0xFFD5D5D5)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        minimumSize: const Size(0, 0),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: () => AppLocaleScope.toggleLocale(context),
      child: Text(
        isArabic ? 'EN' : 'AR',
        style: const TextStyle(
          color: Color(0xFF2A2A2A),
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

const Map<String, String> _en = {
  'goodMorning': 'GOOD MORNING',
  'helloSarah': 'Hello, Sarah.',
  'keepSkinInCheck': "Let's keep your skin in check.",
  'todaysCheck': "TODAY'S CHECK",
  'earlyDetection': 'Early detection\nprevents flare-ups.',
  'startNow': 'Start now',
  'howItWorks': 'HOW IT WORKS',
  'captureYourSkin': 'Capture your skin',
  'clearCloseUpPhoto': 'Clear close-up photo',
  'answerQuestions': 'Answer questions',
  'medicalHistorySymptoms': 'Medical history & symptoms',
  'getYourScore': 'Get your score',
  'riskAndRecommendations': 'Risk & recommendations',
  'recentScans': 'RECENT SCANS',
  'seeAll': 'See all',
  'leftForearm': 'Left forearm',
  'april22': 'Apr 22 - 2 days ago',
  'behindKnee': 'Behind knee',
  'april18': 'Apr 18 - 6 days ago',
  'rightCheek': 'Right cheek',
  'april10': 'Apr 10 - 2 wks ago',
  'newScan': 'New Scan',
  'captureSkin': 'Capture Skin',
  'alignSkinInsideFrame': 'Align skin inside the frame',
  'upload': 'Upload',
  'capture': 'Capture',
  'flash': 'Flash',
  'beforeYouScan': 'BEFORE YOU SCAN',
  'tip1': 'Use natural daylight - avoid shadows and harsh indoor lighting.',
  'tip2': 'Place the skin area clearly inside the camera frame.',
  'tip3': 'Keep the camera steady and avoid blur before capture.',
  'pleaseCaptureFirst': 'Please capture or upload an image first.',
  'medicalHistory': 'Medical History',
  'analyzeNow': 'Analyze Now',
  'noScanImageFound': 'No scan image found. Please capture again.',
  'failedAnalyze': 'Failed to analyze',
  'current': 'Current',
  'scanResult': 'Scan Result',
  'flareRiskNext14Days': 'FLARE-UP RISK - NEXT 14\nDAYS',
  'possibleConditions': 'POSSIBLE CONDITIONS',
  'likelyCauses': 'LIKELY CAUSES',
  'recommendedActions': 'RECOMMENDED ACTIONS',
  'fromQuestionnaireApi': 'From questionnaire/API',
  'share': 'Share',
  'saveResult': 'Save Result',
  'lowRisk': 'Low Risk',
  'mediumRisk': 'Medium Risk',
  'highRisk': 'High Risk',
};

const Map<String, String> _ar = {
  'goodMorning': 'صباح الخير',
  'helloSarah': 'مرحبًا، سارة.',
  'keepSkinInCheck': 'خلينا نطمن على بشرتك.',
  'todaysCheck': 'فحص اليوم',
  'earlyDetection': 'الاكتشاف المبكر\nيمنع تفاقم الحالة.',
  'startNow': 'ابدئي الآن',
  'howItWorks': 'كيف يعمل',
  'captureYourSkin': 'صوري منطقة الجلد',
  'clearCloseUpPhoto': 'صورة قريبة وواضحة',
  'answerQuestions': 'أجيبي على الأسئلة',
  'medicalHistorySymptoms': 'التاريخ المرضي والأعراض',
  'getYourScore': 'احصلي على النتيجة',
  'riskAndRecommendations': 'المخاطر والتوصيات',
  'recentScans': 'آخر الفحوصات',
  'seeAll': 'عرض الكل',
  'leftForearm': 'الساعد الأيسر',
  'april22': '22 أبريل - قبل يومين',
  'behindKnee': 'خلف الركبة',
  'april18': '18 أبريل - قبل 6 أيام',
  'rightCheek': 'الخد الأيمن',
  'april10': '10 أبريل - قبل أسبوعين',
  'newScan': 'فحص جديد',
  'captureSkin': 'تصوير الجلد',
  'alignSkinInsideFrame': 'حاذي الجلد داخل الإطار',
  'upload': 'رفع',
  'capture': 'التقاط',
  'flash': 'فلاش',
  'beforeYouScan': 'قبل الفحص',
  'tip1': 'استخدمي ضوءًا طبيعيًا وتجنبي الظلال والإضاءة القاسية.',
  'tip2': 'ضعي منطقة الجلد بوضوح داخل إطار الكاميرا.',
  'tip3': 'ثبتي الكاميرا وتجنبي التشويش قبل الالتقاط.',
  'pleaseCaptureFirst': 'يرجى التقاط أو رفع صورة أولًا.',
  'medicalHistory': 'التاريخ الطبي',
  'analyzeNow': 'حللي الآن',
  'noScanImageFound': 'لم يتم العثور على صورة الفحص. يرجى المحاولة مجددًا.',
  'failedAnalyze': 'فشل التحليل',
  'current': 'الحالي',
  'scanResult': 'نتيجة الفحص',
  'flareRiskNext14Days': 'خطر التهيج - خلال\n14 يومًا',
  'possibleConditions': 'الحالات المحتملة',
  'likelyCauses': 'الأسباب المرجحة',
  'recommendedActions': 'الإجراءات الموصى بها',
  'fromQuestionnaireApi': 'من الاستبيان/واجهة البرمجة',
  'share': 'مشاركة',
  'saveResult': 'حفظ النتيجة',
  'lowRisk': 'خطر منخفض',
  'mediumRisk': 'خطر متوسط',
  'highRisk': 'خطر مرتفع',
};

const Map<String, String> _arQuestionsTitle = {
  'diagnoses': 'تشخيصات جلدية سابقة',
  'symptoms': 'الأعراض الحالية',
  'stress': 'مستوى التوتر (آخر أسبوعين)',
  'duration': 'منذ متى ظهرت المشكلة؟',
  'trigger': 'المحفزات الأخيرة',
};

const Map<String, String> _arQuestionsSubtitle = {
  'diagnoses': 'اختاري كل ما ينطبق',
  'symptoms': 'اختاري كل ما ينطبق',
  'stress': 'الحالي',
  'duration': 'اختاري خيارًا واحدًا',
  'trigger': 'اختاري خيارًا واحدًا',
};

const Map<String, Map<String, String>> _arQuestionOptions = {
  'diagnoses': {
    'Eczema': 'إكزيما',
    'Psoriasis': 'صدفية',
    'Rosacea': 'وردية',
    'Contact dermatitis': 'التهاب الجلد التماسي',
    'None': 'لا يوجد',
  },
  'symptoms': {
    'Itching': 'حكة',
    'Burning': 'حرقان',
    'Tightness': 'شد',
    'Dryness': 'جفاف',
    'Tingling': 'وخز',
  },
  'duration': {
    'Less than 1 week': 'أقل من أسبوع',
    '1-4 weeks': '1-4 أسابيع',
    '1-6 months': '1-6 أشهر',
    'More than 6 months': 'أكثر من 6 أشهر',
  },
  'trigger': {
    'New product': 'منتج جديد',
    'Weather change': 'تغير الطقس',
    'Stress': 'توتر',
    'Unknown': 'غير معروف',
  },
};
