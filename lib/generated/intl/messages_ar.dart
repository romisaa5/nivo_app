// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ar';

  static String m0(mins) => "فعلي ${mins} د";

  static String m1(count, since) => "${count} جلسة مسجّلة · من ${since}";

  static String m2(pct) => "أهداف ${pct}%";

  static String m3(current, target) => "${current} من ${target} جلسة مسجّلة";

  static String m4(mins) => "مخطط ${mins} د";

  static String m5(count) => "${count} جلسة";

  static String m6(name) => "أهلاً بيك يا ${name}! تم تسجيل الدخول بنجاح.";

  static String m7(hours) => "${hours} س";

  static String m8(duration) => "المدة الفعلية: ${duration}";

  static String m9(actual, planned) => "الفعلي: ${actual} من ${planned}";

  static String m10(score) => "Experimental ${score}/100";

  static String m11(count) => "${count} د";

  static String m12(count) => "${count} ث";

  static String m13(goal) => "هدف واضح: ${goal}";

  static String m14(count) => "المكتبة (${count})";

  static String m15(step, minutes) => "خطوة صغيرة: ${step} · ${minutes} د";

  static String m16(stressDays, lowEnergyDays, highLoadDays) =>
      "في آخر 7 أيام: توتر عالي في ${stressDays} أيام، طاقة قليلة في ${lowEnergyDays} أيام، وحِمل ذهني عالي في ${highLoadDays} أيام.";

  static String m17(count) => "باقي مجالاتك (${count})";

  static String m18(count) => "سجلتها ${count} مرة آخر 7 أيام";

  static String m19(remaining, current, target) =>
      "كمل ${remaining} جلسات كمان عشان تفتح أنماط تركيزك (${current} من ${target}).";

  static String m20(count) => "خلصت ${count} جلسات تركيز النهارده";

  static String m21(minutes) => "${minutes} د";

  static String m22(avg) => "${avg} / 5";

  static String m23(done, total) => "${done} من ${total}";

  static String m24(name) => "أهلاً، ${name}";

  static String m25(hours, minutes) => "${hours}س ${minutes}د";

  static String m26(level) => "تركيز ${level}/5";

  static String m27(hours) => "موبايل أمس ${hours}h";

  static String m28(hours) => "نوم ${hours}h";

  static String m29(level) => "توتر ${level}/5";

  static String m30(hours) => "مذاكرة مخططة ${hours}h";

  static String m31(count) => "و${count} كمان في المخطط. مش لازم كلهم.";

  static String m32(title, days) => "أقرب موعد: ${title} (باقي ${days} يوم)";

  static String m33(days) => "${days} أيام مذاكرة ورا بعض";

  static String m34(area) => "المجال: ${area}";

  static String m35(title) => "تم حذف «${title}»";

  static String m36(priorities) => "أولوياتك: ${priorities}.";

  static String m37(text) => "افتراضات: ${text}";

  static String m38(mode) => "الوضع: ${mode}";

  static String m39(used, cap) => "${used} من ${cap} د";

  static String m40(minutes) => "اتسجلت · ${minutes} د";

  static String m41(title) => "جلسة مذاكرة: ${title}";

  static String m42(days) => "باقي ${days} يوم";

  static String m43(days) => "عدّى من ${days} يوم";

  static String m44(hours) => "${hours} ساعة";

  static String m45(due) => "لحد ${due}";

  static String m46(count) => "${count} أولويات";

  static String m47(count) => "${count} جلسات";

  static String m48(days) => "${days} أيام streak";

  static String m49(mins) => "${mins} دقيقة";

  static String m50(count) => "تفاعلك مع الترشيحات (${count})";

  static String m51(pct) => "تطابق ${pct}%";

  static String m52(count) => "شوف أكتر (${count})";

  static String m53(tab) => "شاشة ${tab} قيد التجهيز حاليًا.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "analyticsAccuracyNote": MessageLookupByLibrary.simpleMessage(
      "كل ما زادت الجلسات ناحية 40 جلسة، بتبقى الأنماط أدق وأوضح.",
    ),
    "analyticsActualLabel": m0,
    "analyticsBestPeriodChip": MessageLookupByLibrary.simpleMessage(
      "الأعلى عندك",
    ),
    "analyticsCompDuration": MessageLookupByLibrary.simpleMessage("مدة الجلسة"),
    "analyticsCompFocus": MessageLookupByLibrary.simpleMessage("التركيز"),
    "analyticsCompGoals": MessageLookupByLibrary.simpleMessage("الأهداف"),
    "analyticsConditionsTitle": MessageLookupByLibrary.simpleMessage(
      "مقارنة ظروف الجلسة",
    ),
    "analyticsDataCountSubtitle": m1,
    "analyticsDataGoodChip": MessageLookupByLibrary.simpleMessage(
      "بيانات كويسة",
    ),
    "analyticsDataStarterChip": MessageLookupByLibrary.simpleMessage(
      "أنماط مبدئية",
    ),
    "analyticsDemoLocked": MessageLookupByLibrary.simpleMessage(
      "معاينة: 14 جلسة",
    ),
    "analyticsDemoUnlocked": MessageLookupByLibrary.simpleMessage(
      "معاينة: 42 جلسة",
    ),
    "analyticsDurationBucketsTitle": MessageLookupByLibrary.simpleMessage(
      "التركيز والإنجاز حسب المدة",
    ),
    "analyticsFactorsTitle": MessageLookupByLibrary.simpleMessage(
      "إيه أكتر حاجة بتأثر في تركيزك؟",
    ),
    "analyticsGoalLabel": m2,
    "analyticsInfoTooltip": MessageLookupByLibrary.simpleMessage("إزاي بنحسب؟"),
    "analyticsLegendAvg": MessageLookupByLibrary.simpleMessage("متوسط متحرك"),
    "analyticsLegendSession": MessageLookupByLibrary.simpleMessage("جلسة"),
    "analyticsLockedBadge": MessageLookupByLibrary.simpleMessage(
      "بيانات غير كافية",
    ),
    "analyticsLockedBody": MessageLookupByLibrary.simpleMessage(
      "سجّل شوية جلسات كمان بنفسك، ووقتها هنقدر نطلعلك أوقات تركيزك الذهبية وأنماطك الحقيقية من غير تخمين.",
    ),
    "analyticsLockedPreviewTitle": MessageLookupByLibrary.simpleMessage(
      "اللي هتحصل عليه",
    ),
    "analyticsLockedProgress": m3,
    "analyticsLowSampleHint": MessageLookupByLibrary.simpleMessage("< 5 جلسات"),
    "analyticsMethodBody": MessageLookupByLibrary.simpleMessage(
      "التحليلات دي بتتحسب محليًا من جلسات تركيزك المسجلة.\n• خط المتوسط المتحرك بيسهّل رؤية الاتجاه العام وسط تغيّرات الأيام.\n• الفترات اللي فيها أقل من 5 جلسات بتظهر باهتة لإن العيّنة لسه صغيرة.\n• بنحتاج 20 جلسة على الأقل قبل عرض أنماط موثوقة.",
    ),
    "analyticsMethodTitle": MessageLookupByLibrary.simpleMessage("إزاي بنحسب؟"),
    "analyticsPlannedLabel": m4,
    "analyticsPlannedVsActualTitle": MessageLookupByLibrary.simpleMessage(
      "المدة المخططة مقابل الفعلية",
    ),
    "analyticsPreviewDurDesc": MessageLookupByLibrary.simpleMessage(
      "المدة الأنسب ليك ونسبة الالتزام بالوقت المخطط",
    ),
    "analyticsPreviewDurTitle": MessageLookupByLibrary.simpleMessage("المدة"),
    "analyticsPreviewFacDesc": MessageLookupByLibrary.simpleMessage(
      "تأثير الموبايل والطاقة والتوتر والكافيين على جلساتك",
    ),
    "analyticsPreviewFacTitle": MessageLookupByLibrary.simpleMessage(
      "التركيز والتشتت",
    ),
    "analyticsPreviewTimeDesc": MessageLookupByLibrary.simpleMessage(
      "أفضل وقت في اليوم بتحقق فيه تركيز وإنجاز",
    ),
    "analyticsPreviewTimeTitle": MessageLookupByLibrary.simpleMessage("الوقت"),
    "analyticsPreviewTrendDesc": MessageLookupByLibrary.simpleMessage(
      "تطور تركيزك عبر آخر الجلسات مقارنة بالبداية",
    ),
    "analyticsPreviewTrendTitle": MessageLookupByLibrary.simpleMessage(
      "الاتجاه",
    ),
    "analyticsRecentComparisonTitle": MessageLookupByLibrary.simpleMessage(
      "مقارنة آخر 10 جلسات",
    ),
    "analyticsRecentSubtitle": MessageLookupByLibrary.simpleMessage(
      "البداية ← آخر 10",
    ),
    "analyticsSeeRecsButton": MessageLookupByLibrary.simpleMessage(
      "شوف الترشيحات",
    ),
    "analyticsSessionsShort": m5,
    "analyticsTabDuration": MessageLookupByLibrary.simpleMessage("المدة"),
    "analyticsTabFocus": MessageLookupByLibrary.simpleMessage("التركيز"),
    "analyticsTabTime": MessageLookupByLibrary.simpleMessage("الوقت"),
    "analyticsTabTrend": MessageLookupByLibrary.simpleMessage("الاتجاه"),
    "analyticsTimeOfDayTitle": MessageLookupByLibrary.simpleMessage(
      "أداءك حسب وقت اليوم",
    ),
    "analyticsTitle": MessageLookupByLibrary.simpleMessage("تحليلاتي"),
    "analyticsToRecsTitle": MessageLookupByLibrary.simpleMessage(
      "من التحليل للترشيحات",
    ),
    "analyticsTopInsightsTitle": MessageLookupByLibrary.simpleMessage(
      "أهم ملاحظاتك",
    ),
    "analyticsTrendChartTitle": MessageLookupByLibrary.simpleMessage(
      "منحنى التركيز عبر الجلسات",
    ),
    "analyticsTrendImprovingChip": MessageLookupByLibrary.simpleMessage(
      "بيتحسّن",
    ),
    "analyticsWeeklySessionsTitle": MessageLookupByLibrary.simpleMessage(
      "جلسات كل أسبوع",
    ),
    "apiErrorNoInternet": MessageLookupByLibrary.simpleMessage(
      "مفيش اتصال بالإنترنت، تأكد من الشبكة.",
    ),
    "apiErrorServer": MessageLookupByLibrary.simpleMessage(
      "الخادم بيواجه مشكلة مؤقتة، جرب كمان شوية.",
    ),
    "apiErrorTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الاتصال بالخادم، حاول تاني.",
    ),
    "apiErrorUnauthorized": MessageLookupByLibrary.simpleMessage(
      "مفتاح الخدمة غير مصرح به حاليًا.",
    ),
    "apiErrorUnknown": MessageLookupByLibrary.simpleMessage(
      "حصل خطأ غير متوقع في الاتصال.",
    ),
    "apiErrorValidation": MessageLookupByLibrary.simpleMessage(
      "القيم المدخلة مش مناسبة للتقدير.",
    ),
    "areaFitDesc": MessageLookupByLibrary.simpleMessage(
      "اهتمام خفيف بجسمك وحركتك لدعم تركيزك.",
    ),
    "areaFitMicroStep": MessageLookupByLibrary.simpleMessage(
      "تمشية خفيفة بره الشاشة",
    ),
    "areaFitTitle": MessageLookupByLibrary.simpleMessage("الصحة والرياضة"),
    "areaHabDesc": MessageLookupByLibrary.simpleMessage(
      "بناء خطوات صغيرة مستمرة أهم من الكمال.",
    ),
    "areaHabMicroStep": MessageLookupByLibrary.simpleMessage(
      "أصغر نسخة من العادة",
    ),
    "areaHabTitle": MessageLookupByLibrary.simpleMessage("العادات والانضباط"),
    "areaLearnDesc": MessageLookupByLibrary.simpleMessage(
      "تطوير فهمك ومهاراتك على قد طاقتك ووقتك.",
    ),
    "areaLearnMicroStep": MessageLookupByLibrary.simpleMessage(
      "ملخّص فكرة واحدة",
    ),
    "areaLearnTitle": MessageLookupByLibrary.simpleMessage("التعلّم والمعرفة"),
    "areaMindDesc": MessageLookupByLibrary.simpleMessage(
      "فهم أسلوب تفكيرك بهدوء ومن غير جلد ذات.",
    ),
    "areaMindMicroStep": MessageLookupByLibrary.simpleMessage(
      "سؤال تأمّل واحد",
    ),
    "areaMindTitle": MessageLookupByLibrary.simpleMessage(
      "الوعي الذاتي والعقلية",
    ),
    "areaRelDesc": MessageLookupByLibrary.simpleMessage(
      "تواصل دافئ وحدود صحية مع اللي حواليك.",
    ),
    "areaRelMicroStep": MessageLookupByLibrary.simpleMessage(
      "رسالة اطمئنان سريعة",
    ),
    "areaRelTitle": MessageLookupByLibrary.simpleMessage("التواصل والعلاقات"),
    "areaSpiDesc": MessageLookupByLibrary.simpleMessage(
      "لحظات هدوء ومعنى شخصي على طريقتك.",
    ),
    "areaSpiMicroStep": MessageLookupByLibrary.simpleMessage(
      "٣ دقايق امتنان أو ذكر",
    ),
    "areaSpiTitle": MessageLookupByLibrary.simpleMessage(
      "الروحانيات (اختياري)",
    ),
    "areaWellDesc": MessageLookupByLibrary.simpleMessage(
      "مساحة هادية لمتابعة راحتك النفسية وتخفيف الضغط اليومي.",
    ),
    "areaWellMicroStep": MessageLookupByLibrary.simpleMessage(
      "تنفّس بطيء 4-7-8",
    ),
    "areaWellTitle": MessageLookupByLibrary.simpleMessage("الصحة النفسية"),
    "authBrandName": MessageLookupByLibrary.simpleMessage("NIVO"),
    "authCreateAccountBubble": MessageLookupByLibrary.simpleMessage(
      "قولّي إنت مين عشان أعرفك.",
    ),
    "authCreateAccountButton": MessageLookupByLibrary.simpleMessage(
      "إنشاء الحساب",
    ),
    "authCreateAccountLink": MessageLookupByLibrary.simpleMessage("أنشئ حساب"),
    "authCreateAccountSubtitle": MessageLookupByLibrary.simpleMessage(
      "سجّل جلسات مذاكرتك واكتشف أنماط تركيزك.",
    ),
    "authCreateAccountTitle": MessageLookupByLibrary.simpleMessage(
      "إنشاء حساب جديد",
    ),
    "authCreateEmailHint": MessageLookupByLibrary.simpleMessage(
      "eman_focus@example.com",
    ),
    "authEmailInvalidError": MessageLookupByLibrary.simpleMessage(
      "اكتب بريد صحيح، زي name@example.com",
    ),
    "authEmailLabel": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني أو اسم المستخدم",
    ),
    "authEmailRequiredError": MessageLookupByLibrary.simpleMessage(
      "من فضلك اكتب بريدك الإلكتروني",
    ),
    "authErrorEmailInUse": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني ده مستخدم بالفعل.",
    ),
    "authErrorInvalidCredential": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني أو كلمة المرور غير صحيحة.",
    ),
    "authErrorInvalidEmail": MessageLookupByLibrary.simpleMessage(
      "صيغة البريد الإلكتروني غير صحيحة.",
    ),
    "authErrorNetwork": MessageLookupByLibrary.simpleMessage(
      "مفيش اتصال بالإنترنت، تأكد من الشبكة وحاول تاني.",
    ),
    "authErrorNotConfigured": MessageLookupByLibrary.simpleMessage(
      "خدمة المصادقة في Firebase غير مهيأة أو غير مفعّلة بعد لهذا المشروع.",
    ),
    "authErrorOperationNotAllowed": MessageLookupByLibrary.simpleMessage(
      "التسجيل بالبريد الإلكتروني وكلمة المرور غير مفعّل حالياً في إعدادات Firebase.",
    ),
    "authErrorTooManyRequests": MessageLookupByLibrary.simpleMessage(
      "محاولات كتيرة في وقت قصير، استنى شوية وحاول تاني.",
    ),
    "authErrorUnknown": MessageLookupByLibrary.simpleMessage(
      "حصل خطأ غير متوقع، حاول مرة تانية.",
    ),
    "authErrorUserDisabled": MessageLookupByLibrary.simpleMessage(
      "تم تعطيل هذا الحساب. تواصل مع الدعم.",
    ),
    "authErrorUserNotFound": MessageLookupByLibrary.simpleMessage(
      "مفيش حساب مسجل بالبريد ده.",
    ),
    "authErrorWeakPassword": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور ضعيفة، استخدم كلمة أقوى (6 أحرف على الأقل).",
    ),
    "authErrorWrongPassword": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور غير صحيحة، حاول تاني.",
    ),
    "authFirstTimePrompt": MessageLookupByLibrary.simpleMessage(
      "أول مرة هنا؟ ",
    ),
    "authFullNameHint": MessageLookupByLibrary.simpleMessage("ايمان احمد جبر"),
    "authFullNameLabel": MessageLookupByLibrary.simpleMessage("الاسم الكامل"),
    "authGoogleBetaButton": MessageLookupByLibrary.simpleMessage(
      "الدخول بحساب Google (تجريبي)",
    ),
    "authGoogleBetaUnavailable": MessageLookupByLibrary.simpleMessage(
      "تسجيل الدخول بحساب Google (تجريبي) قيد التجهيز حالياً.",
    ),
    "authHaveAccountPrompt": MessageLookupByLibrary.simpleMessage(
      "عندك حساب؟ ",
    ),
    "authLoginBubble": MessageLookupByLibrary.simpleMessage(
      "رجعتلي! نيفو بتاعك كان مستنيك.",
    ),
    "authLoginButton": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "authLoginEmailHint": MessageLookupByLibrary.simpleMessage(
      "name@example.com",
    ),
    "authLoginSubtitle": MessageLookupByLibrary.simpleMessage(
      "سجّل دخولك وكمّل مذاكرتك.",
    ),
    "authLoginSuccessFallback": MessageLookupByLibrary.simpleMessage(
      "تم تسجيل الدخول بنجاح!",
    ),
    "authLoginSuccessMessage": m6,
    "authLoginTitle": MessageLookupByLibrary.simpleMessage("أهلاً بعودتك"),
    "authNameLengthError": MessageLookupByLibrary.simpleMessage(
      "الاسم لازم يكون حرفين على الأقل",
    ),
    "authNameRequiredError": MessageLookupByLibrary.simpleMessage(
      "من فضلك اكتب اسمك الكامل",
    ),
    "authPasswordHint": MessageLookupByLibrary.simpleMessage("••••••••••"),
    "authPasswordLabel": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "authPasswordMinLengthError": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور لازم تكون 6 أحرف على الأقل",
    ),
    "authPasswordRequiredError": MessageLookupByLibrary.simpleMessage(
      "من فضلك اكتب كلمة المرور",
    ),
    "authRegisterSuccessMessage": MessageLookupByLibrary.simpleMessage(
      "تم إنشاء حسابك بنجاح!",
    ),
    "authSignInLink": MessageLookupByLibrary.simpleMessage("سجّل دخولك"),
    "authSignedOutMessage": MessageLookupByLibrary.simpleMessage(
      "تم تسجيل الخروج بنجاح.",
    ),
    "checkInBackButton": MessageLookupByLibrary.simpleMessage("رجوع"),
    "checkInBubbleDefault": MessageLookupByLibrary.simpleMessage(
      "كل رقم هنا بيساعدني أفهم يومك أحسن.",
    ),
    "checkInBubbleHighFocus": MessageLookupByLibrary.simpleMessage(
      "تركيزك عالي النهارده، فرصة حلوة لجلسة قوية!",
    ),
    "checkInBubbleHighStress": MessageLookupByLibrary.simpleMessage(
      "التوتر عالي شوية — ابدأ بأسهل مهمة عشان تدخل في المود.",
    ),
    "checkInBubbleLowFocus": MessageLookupByLibrary.simpleMessage(
      "التركيز قليل شوية؟ عادي، نبدأ بحاجة خفيفة.",
    ),
    "checkInBubbleLowSleep": MessageLookupByLibrary.simpleMessage(
      "نومك قليل النهارده. خلي الجلسات قصيرة وخد بريكات أكتر.",
    ),
    "checkInBubbleLowStress": MessageLookupByLibrary.simpleMessage(
      "حالتك هادية ورايقة! وقت ممتاز تخلص فيه حاجة مهمة.",
    ),
    "checkInCalculateButton": MessageLookupByLibrary.simpleMessage(
      "احسب التقدير التجريبي",
    ),
    "checkInFocusQuestion": MessageLookupByLibrary.simpleMessage(
      "مستوى التركيز دلوقتي (1 مشتّت جدًا — 5 مركز جدًا)",
    ),
    "checkInHoursUnit": m7,
    "checkInPhoneQuestion": MessageLookupByLibrary.simpleMessage(
      "استخدمت الموبايل كام ساعة امبارح؟",
    ),
    "checkInSleepQuestion": MessageLookupByLibrary.simpleMessage(
      "نمت كام ساعة؟",
    ),
    "checkInStressQuestion": MessageLookupByLibrary.simpleMessage(
      "مستوى التوتر دلوقتي (1 هادي — 5 متوتر جدًا)",
    ),
    "checkInStudyQuestion": MessageLookupByLibrary.simpleMessage(
      "هتذاكر كام ساعة النهارده إجمالًا؟",
    ),
    "checkInSubtitle": MessageLookupByLibrary.simpleMessage(
      "مرة في اليوم. تقدر تعدّله بعدين والتقدير بيتحدّث.",
    ),
    "checkInTitle": MessageLookupByLibrary.simpleMessage("Check-in اليومي"),
    "checkInUpdatedSnackbar": MessageLookupByLibrary.simpleMessage(
      "التقدير اتحدّث",
    ),
    "firestoreSyncError": MessageLookupByLibrary.simpleMessage(
      "تعذر حفظ التغييرات سحابيًا، تأكد من الإنترنت.",
    ),
    "focusAbandonBubble": MessageLookupByLibrary.simpleMessage(
      "مفيش مشكلة خالص. أحيانًا الوقفة بتكون أذكى قرار.",
    ),
    "focusAbandonButton": MessageLookupByLibrary.simpleMessage("وقّفت الجلسة"),
    "focusAbandonConfirmDesc": MessageLookupByLibrary.simpleMessage(
      "تقدر تسجّل الوقت اللي ذاكرته كجلسة متوقفة أو تمسحها.",
    ),
    "focusAbandonConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "توقّف الجلسة دلوقتي؟",
    ),
    "focusAbandonConfirmYes": MessageLookupByLibrary.simpleMessage(
      "وقّف الجلسة",
    ),
    "focusAbandonDurationLabel": m8,
    "focusAbandonNote": MessageLookupByLibrary.simpleMessage(
      "تسجيل الجلسة المتوقفة بيساعد نيفو يفهم إيه اللي بيقطع تركيزك من غير أي لوم.",
    ),
    "focusAbandonTitle": MessageLookupByLibrary.simpleMessage("وقّفت الجلسة"),
    "focusAbandonedChip": MessageLookupByLibrary.simpleMessage("متوقفة"),
    "focusActualVsPlanned": m9,
    "focusAfterAbandonedNote": MessageLookupByLibrary.simpleMessage(
      "الجلسة اتسجلت كمتوقفة ومش بتتحسب في تقييم الأهداف.",
    ),
    "focusAfterCardTitle": MessageLookupByLibrary.simpleMessage(
      "بعد الجلسة — تركيزك وإنجاز هدفك",
    ),
    "focusBackButton": MessageLookupByLibrary.simpleMessage("رجوع"),
    "focusBeforeCardTitle": MessageLookupByLibrary.simpleMessage(
      "قبل الجلسة — تقدير اليوم",
    ),
    "focusBeforeEmptyNote": MessageLookupByLibrary.simpleMessage(
      "مفيش check-in اتسجل النهارده للمقارنة.",
    ),
    "focusBreaks0": MessageLookupByLibrary.simpleMessage("٠"),
    "focusBreaks1": MessageLookupByLibrary.simpleMessage("١"),
    "focusBreaks2": MessageLookupByLibrary.simpleMessage("٢"),
    "focusBreaks3Plus": MessageLookupByLibrary.simpleMessage("٣+"),
    "focusBreaksLabel": MessageLookupByLibrary.simpleMessage("البريكات"),
    "focusCaffeineLabel": MessageLookupByLibrary.simpleMessage("الكافيين"),
    "focusCaffeineNo": MessageLookupByLibrary.simpleMessage("لا"),
    "focusCaffeineYes": MessageLookupByLibrary.simpleMessage("شربت"),
    "focusCheer1": MessageLookupByLibrary.simpleMessage(
      "مكملين بهدوء… خطوة بخطوة.",
    ),
    "focusCheer2": MessageLookupByLibrary.simpleMessage(
      "تركيزك دلوقتي أهم من السرعة.",
    ),
    "focusCheer3": MessageLookupByLibrary.simpleMessage(
      "سيب الموبايل على جنب واستمر.",
    ),
    "focusCheer4": MessageLookupByLibrary.simpleMessage(
      "إنت ماشي كويس جدًا، كمل!",
    ),
    "focusCheer5": MessageLookupByLibrary.simpleMessage(
      "دقايق صغيرة بتفرق كتير في الآخر.",
    ),
    "focusCheer6": MessageLookupByLibrary.simpleMessage(
      "أنا هنا ساكت، بس بشجعك!",
    ),
    "focusComparisonHigh": MessageLookupByLibrary.simpleMessage(
      "أداءك الفعلي كان أقوى من التقدير! استمر على نفس الإيقاع.",
    ),
    "focusComparisonLow": MessageLookupByLibrary.simpleMessage(
      "التشتت أو التعب أثّروا شوية — جرّب جلسة أقصر المرة الجاية.",
    ),
    "focusComparisonMatched": MessageLookupByLibrary.simpleMessage(
      "النتيجة ماشية مع تقدير اليوم بشكل قريب جدًا.",
    ),
    "focusCompletedEarlyTitle": MessageLookupByLibrary.simpleMessage(
      "الجلسة خلصت",
    ),
    "focusCompletedFullTitle": MessageLookupByLibrary.simpleMessage(
      "خلّصت المدة كلها!",
    ),
    "focusConditionsTitle": MessageLookupByLibrary.simpleMessage(
      "حالتك وقت الجلسة",
    ),
    "focusConfigSectionTitle": MessageLookupByLibrary.simpleMessage("الجلسة"),
    "focusDifficultyLabel": MessageLookupByLibrary.simpleMessage(
      "صعوبة المهمة (اختياري)",
    ),
    "focusDiscardSessionButton": MessageLookupByLibrary.simpleMessage("امسحها"),
    "focusDistractions0": MessageLookupByLibrary.simpleMessage("٠"),
    "focusDistractions1To2": MessageLookupByLibrary.simpleMessage("١–٢"),
    "focusDistractions3To5": MessageLookupByLibrary.simpleMessage("٣–٥"),
    "focusDistractions6Plus": MessageLookupByLibrary.simpleMessage("٦+"),
    "focusDistractionsLabel": MessageLookupByLibrary.simpleMessage("المشتتات"),
    "focusDurationLabel": MessageLookupByLibrary.simpleMessage(
      "المدة (بالدقايق)",
    ),
    "focusEnergyLabel": MessageLookupByLibrary.simpleMessage("الطاقة"),
    "focusEnergyLegend": MessageLookupByLibrary.simpleMessage(
      "1 فاضي — 5 مليان",
    ),
    "focusEstimateChip": m10,
    "focusEstimateWithout": MessageLookupByLibrary.simpleMessage(
      "من غير تقدير",
    ),
    "focusFinishEarlyButton": MessageLookupByLibrary.simpleMessage(
      "خلّصت بدري",
    ),
    "focusGoalHint": MessageLookupByLibrary.simpleMessage(
      "مثلاً: أحل 10 مسائل",
    ),
    "focusGoalLabel": MessageLookupByLibrary.simpleMessage(
      "هدف الجلسة (اختياري)",
    ),
    "focusGoalOutcomeLabel": MessageLookupByLibrary.simpleMessage(
      "إنجاز الهدف",
    ),
    "focusHistoryAction": MessageLookupByLibrary.simpleMessage("السجل"),
    "focusHistoryEmpty": MessageLookupByLibrary.simpleMessage(
      "لسه مفيش جلسات مسجلة. ابدأ أول جلسة تركيز دلوقتي!",
    ),
    "focusHistoryTitle": MessageLookupByLibrary.simpleMessage("سجل الجلسات"),
    "focusHomeAction": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "focusHungerFull": MessageLookupByLibrary.simpleMessage("شبعان"),
    "focusHungerHungry": MessageLookupByLibrary.simpleMessage("جعان"),
    "focusHungerLabel": MessageLookupByLibrary.simpleMessage("الجوع"),
    "focusInProgressTopBar": MessageLookupByLibrary.simpleMessage(
      "جلسة قيد التنفيذ",
    ),
    "focusLogAbandonedButton": MessageLookupByLibrary.simpleMessage(
      "سجّلها كمتوقفة",
    ),
    "focusMinutesShort": m11,
    "focusNewSessionAction": MessageLookupByLibrary.simpleMessage("جلسة جديدة"),
    "focusNextStepTitle": MessageLookupByLibrary.simpleMessage("الخطوة الجاية"),
    "focusOutcomeMet": MessageLookupByLibrary.simpleMessage("خلصت هدفي"),
    "focusOutcomeMissed": MessageLookupByLibrary.simpleMessage("ماخلصتوش"),
    "focusOutcomePartial": MessageLookupByLibrary.simpleMessage("خلصت جزء منه"),
    "focusPhoneAway": MessageLookupByLibrary.simpleMessage("بعيد عني"),
    "focusPhoneLabel": MessageLookupByLibrary.simpleMessage("مكان الموبايل"),
    "focusPhoneNearby": MessageLookupByLibrary.simpleMessage("جنبي"),
    "focusPreRecChip": MessageLookupByLibrary.simpleMessage("ترشيح"),
    "focusPreRecTitle": MessageLookupByLibrary.simpleMessage("قبل ما تبدأ"),
    "focusRatingLabel": MessageLookupByLibrary.simpleMessage("مستوى التركيز"),
    "focusReflectionTitle": MessageLookupByLibrary.simpleMessage(
      "قولّي الجلسة كانت إزاي",
    ),
    "focusRemainingLabel": MessageLookupByLibrary.simpleMessage("المتبقي"),
    "focusSaveButton": MessageLookupByLibrary.simpleMessage("حفظ الجلسة"),
    "focusSavedSnackbar": MessageLookupByLibrary.simpleMessage("اتحفظت الجلسة"),
    "focusSecondsShort": m12,
    "focusSetupBubbleDefault": MessageLookupByLibrary.simpleMessage(
      "اختر نوع المهمة والمدة، وأنا هفضل جنبك من غير إزعاج.",
    ),
    "focusSetupBubbleHighStress": MessageLookupByLibrary.simpleMessage(
      "توترك عالي شوية — ٢٥ دقيقة كفاية عشان تبدأ بهدوء.",
    ),
    "focusSetupBubblePhoneNearby": MessageLookupByLibrary.simpleMessage(
      "لو الموبايل جنبك، حاول تقلب الشاشة أو تسيبه بعيد شوية.",
    ),
    "focusSetupBubbleReadyLong": MessageLookupByLibrary.simpleMessage(
      "طاقتك ممتازة وموبايلك بعيد! جلسة قوية مستنياك.",
    ),
    "focusSetupBubbleWithGoal": m13,
    "focusSetupSubtitle": MessageLookupByLibrary.simpleMessage(
      "ظبّط هدفك ومدة التركيز عشان نيفو يظبط الإيقاع معاك.",
    ),
    "focusSetupTitle": MessageLookupByLibrary.simpleMessage("إعداد الجلسة"),
    "focusSpeedDemoBadge": MessageLookupByLibrary.simpleMessage(
      "عرض مُسرّع: الثانية = دقيقة",
    ),
    "focusSpeedToggleFast": MessageLookupByLibrary.simpleMessage(
      "السرعة العادية (1x)",
    ),
    "focusSpeedToggleNormal": MessageLookupByLibrary.simpleMessage(
      "تسريع العرض (60x)",
    ),
    "focusStartButton": MessageLookupByLibrary.simpleMessage(
      "ابدأ جلسة التركيز",
    ),
    "focusStateSectionTitle": MessageLookupByLibrary.simpleMessage(
      "حالتك دلوقتي",
    ),
    "focusStressLabel": MessageLookupByLibrary.simpleMessage("التوتر"),
    "focusStressLegend": MessageLookupByLibrary.simpleMessage(
      "1 هادي — 5 متوتر جدًا",
    ),
    "focusSummaryBreaksStat": MessageLookupByLibrary.simpleMessage("البريكات"),
    "focusSummaryDistractionsStat": MessageLookupByLibrary.simpleMessage(
      "المشتتات",
    ),
    "focusSummaryDurationStat": MessageLookupByLibrary.simpleMessage(
      "المدة الفعلية",
    ),
    "focusSummaryFocusStat": MessageLookupByLibrary.simpleMessage(
      "التركيز المسجّل",
    ),
    "focusSummaryTitle": MessageLookupByLibrary.simpleMessage("ملخص الجلسة"),
    "focusTaskProblems": MessageLookupByLibrary.simpleMessage("حل مسائل"),
    "focusTaskReading": MessageLookupByLibrary.simpleMessage("قراءة"),
    "focusTaskReview": MessageLookupByLibrary.simpleMessage("مراجعة"),
    "focusTaskSummary": MessageLookupByLibrary.simpleMessage("تلخيص"),
    "focusTaskTypeLabel": MessageLookupByLibrary.simpleMessage("نوع المهمة"),
    "growthDoneButton": MessageLookupByLibrary.simpleMessage("تم"),
    "growthEditAreasButton": MessageLookupByLibrary.simpleMessage(
      "تعديل مجالاتي",
    ),
    "growthIDidItButton": MessageLookupByLibrary.simpleMessage("عملتها"),
    "growthIDidItSnackbar": MessageLookupByLibrary.simpleMessage(
      "اتسجلت. ومفيش حد بيحاسبك",
    ),
    "growthLibraryButton": m14,
    "growthManageSheetSubtitle": MessageLookupByLibrary.simpleMessage(
      "فعّل اللي يهمك ونجم لحد أولويتين بس.",
    ),
    "growthManageSheetTitle": MessageLookupByLibrary.simpleMessage(
      "اختيار المجالات والأولويات",
    ),
    "growthMicroStepBadge": m15,
    "growthMoodChartTitle": MessageLookupByLibrary.simpleMessage(
      "حالتك عبر الأيام",
    ),
    "growthMoodFromLogsChip": MessageLookupByLibrary.simpleMessage("من تسجيلك"),
    "growthMoodNotEnoughLogs": MessageLookupByLibrary.simpleMessage(
      "سجّل حالتك من الرئيسية لمدة ٣ أيام على الأقل عشان يظهرلك ملخص لطيف هنا.",
    ),
    "growthMoodSummary": m16,
    "growthNoActiveAreasSubtitle": MessageLookupByLibrary.simpleMessage(
      "فعّل مجال على الأقل من تعديل مجالاتي عشان تبدأ.",
    ),
    "growthNoPrioritiesSubtitle": MessageLookupByLibrary.simpleMessage(
      "اضغط تعديل مجالاتي ونجم مجال أو اتنين عشان يظهروا هنا.",
    ),
    "growthNoPrioritiesTitle": MessageLookupByLibrary.simpleMessage(
      "لسه مختارتش أولوية",
    ),
    "growthOtherAreasToggle": m17,
    "growthPrioritiesSectionTitle": MessageLookupByLibrary.simpleMessage(
      "أولوياتك الحالية",
    ),
    "growthPriorityChip": MessageLookupByLibrary.simpleMessage("أولوية"),
    "growthPriorityLimitSnackbar": MessageLookupByLibrary.simpleMessage(
      "لحد أولويتين بس، عشان منزحمش",
    ),
    "growthRecAlreadySavedSnackbar": MessageLookupByLibrary.simpleMessage(
      "موجود بالفعل في مكتبتك",
    ),
    "growthRecKindHabit": MessageLookupByLibrary.simpleMessage("عادة"),
    "growthRecKindTechnique": MessageLookupByLibrary.simpleMessage("أسلوب"),
    "growthRecsAllButton": MessageLookupByLibrary.simpleMessage("كل الترشيحات"),
    "growthRecsAnalyticsButton": MessageLookupByLibrary.simpleMessage(
      "تحليلاتي",
    ),
    "growthRecsEmpty": MessageLookupByLibrary.simpleMessage(
      "مفيش ترشيحات حالية — فعّل مجالات أكتر أو جرب بعدين.",
    ),
    "growthRecsTitle": MessageLookupByLibrary.simpleMessage("مقترح ليك"),
    "growthReflectionDeletedSnackbar": MessageLookupByLibrary.simpleMessage(
      "تم حذف الملاحظة",
    ),
    "growthReflectionEmpty": MessageLookupByLibrary.simpleMessage(
      "لسه مكتبتش ملاحظات. مساحة هادية ليك لوحدك.",
    ),
    "growthReflectionHint": MessageLookupByLibrary.simpleMessage(
      "اكتب اللي في بالك (اختياري)",
    ),
    "growthReflectionLocalChip": MessageLookupByLibrary.simpleMessage(
      "محفوظ محليًا بس",
    ),
    "growthReflectionSaveButton": MessageLookupByLibrary.simpleMessage("احفظ"),
    "growthReflectionSavedSnackbar": MessageLookupByLibrary.simpleMessage(
      "تم حفظ التأمل محليًا",
    ),
    "growthReflectionTitle": MessageLookupByLibrary.simpleMessage("تأمل شخصي"),
    "growthSevenDayProgress": m18,
    "growthSpiOptionalNote": MessageLookupByLibrary.simpleMessage(
      "انت اللي بتحدد اللي تتابعه، ومفيش تذنيب لو فاتك حاجة.",
    ),
    "growthSubtitle": MessageLookupByLibrary.simpleMessage(
      "اختار اللي يهمك، ومش لازم كله.",
    ),
    "growthTabMoodReflections": MessageLookupByLibrary.simpleMessage(
      "حالتي وتأملاتي",
    ),
    "growthTabMyAreas": MessageLookupByLibrary.simpleMessage("مجالاتي"),
    "growthTitle": MessageLookupByLibrary.simpleMessage("رحلتي"),
    "homeAllHistoryButton": MessageLookupByLibrary.simpleMessage("كل السجل"),
    "homeAllRecsButton": MessageLookupByLibrary.simpleMessage("كل الترشيحات"),
    "homeAnalyticsLockedText": m19,
    "homeAnalyticsTitle": MessageLookupByLibrary.simpleMessage(
      "أنماط التركيز الشخصية",
    ),
    "homeAnalyticsViewDetailsButton": MessageLookupByLibrary.simpleMessage(
      "شوف التفاصيل",
    ),
    "homeAnalyticsViewFullButton": MessageLookupByLibrary.simpleMessage(
      "شوف تحليلك الكامل",
    ),
    "homeAvgFocusLabel": MessageLookupByLibrary.simpleMessage("متوسط التركيز"),
    "homeCheckInEmptyDescription": MessageLookupByLibrary.simpleMessage(
      "جاوب على ٥ أسئلة سريعة عن نومك وتوترك وتركيزك وخطتك النهارده عشان نطلعلك تقدير تجريبي.",
    ),
    "homeCompletedSessionsToday": m20,
    "homeDefaultUserName": MessageLookupByLibrary.simpleMessage("أحمد"),
    "homeDemoChip": MessageLookupByLibrary.simpleMessage("Demo"),
    "homeDurationMinutes": m21,
    "homeEditCheckInButton": MessageLookupByLibrary.simpleMessage(
      "عدّل الـ check-in",
    ),
    "homeEnergyLabel": MessageLookupByLibrary.simpleMessage("الطاقة"),
    "homeEnergyLegend": MessageLookupByLibrary.simpleMessage(
      "1 فاضي — 5 مليان",
    ),
    "homeExperimentalChip": MessageLookupByLibrary.simpleMessage(
      "Experimental",
    ),
    "homeFeaturedRecHeader": MessageLookupByLibrary.simpleMessage(
      "ترشيح واحد ليك",
    ),
    "homeFocusRatio": m22,
    "homeGoalsAchievedLabel": MessageLookupByLibrary.simpleMessage(
      "أهداف اتحققت",
    ),
    "homeGoalsRatio": m23,
    "homeGreeting": m24,
    "homeHideButton": MessageLookupByLibrary.simpleMessage("إخفاء"),
    "homeHoursMinutes": m25,
    "homeMentalLoadLabel": MessageLookupByLibrary.simpleMessage(
      "الحِمل الذهني",
    ),
    "homeMentalLoadLegend": MessageLookupByLibrary.simpleMessage(
      "1 خفيف — 5 زحمة جدًا",
    ),
    "homeMentalLoadToggle": MessageLookupByLibrary.simpleMessage(
      "زوّد: الحِمل الذهني (اختياري)",
    ),
    "homeMetricFocus": m26,
    "homeMetricPhone": m27,
    "homeMetricSleep": m28,
    "homeMetricStress": m29,
    "homeMetricStudy": m30,
    "homeMoodBubbleDefault": MessageLookupByLibrary.simpleMessage(
      "صباح الخير! قولي مزاجك وطاقتك عاملين إيه النهارده؟",
    ),
    "homeMoodBubbleHeavyDay": MessageLookupByLibrary.simpleMessage(
      "واضح إنه يوم تقيل شوية. خدها خطوة خطوة ومفيش ضغط.",
    ),
    "homeMoodBubbleLogged": MessageLookupByLibrary.simpleMessage(
      "تمام، سجلتها. هنمشي على قد حالك.",
    ),
    "homeMoodLabel": MessageLookupByLibrary.simpleMessage("المزاج"),
    "homeMoodLegend": MessageLookupByLibrary.simpleMessage("1 وحش — 5 كويس"),
    "homeMoreTasksNote": m31,
    "homeNearestDeadline": m32,
    "homeNewChip": MessageLookupByLibrary.simpleMessage("جديد"),
    "homeNoTasksCalm": MessageLookupByLibrary.simpleMessage(
      "مفيش حاجة مخططة. ومحدش بيتحاسب على يوم هادي.",
    ),
    "homePlannerButton": MessageLookupByLibrary.simpleMessage("المخطط"),
    "homePriorityLearning": MessageLookupByLibrary.simpleMessage(
      "التعلّم والمعرفة",
    ),
    "homePriorityMentalHealth": MessageLookupByLibrary.simpleMessage(
      "الصحة النفسية",
    ),
    "homeProductivityDisclaimer": MessageLookupByLibrary.simpleMessage(
      "التقدير ده تجريبي وبيعتمد على Check-in اليومي ومقارنة جلساتك.",
    ),
    "homeProductivityHeroTitle": MessageLookupByLibrary.simpleMessage(
      "تقدير إنتاجية اليوم",
    ),
    "homeProductivityHigh": MessageLookupByLibrary.simpleMessage(
      "إنتاجية عالية",
    ),
    "homeProductivityLow": MessageLookupByLibrary.simpleMessage(
      "إنتاجية منخفضة",
    ),
    "homeProductivityMedium": MessageLookupByLibrary.simpleMessage(
      "إنتاجية متوسطة",
    ),
    "homeReadyToStudyBubble": MessageLookupByLibrary.simpleMessage(
      "اختار مادة أو مهمة، وأنا هحسبلك الوقت والتركيز.",
    ),
    "homeReadyToStudySubtitle": MessageLookupByLibrary.simpleMessage(
      "مفيش تشتيت أثناء الجلسة — نيفو هيستناك بعد ما تخلص.",
    ),
    "homeReadyToStudyTitle": MessageLookupByLibrary.simpleMessage(
      "جاهز تذاكر؟",
    ),
    "homeRecBenefitPrefix": MessageLookupByLibrary.simpleMessage("هتستفيد:"),
    "homeRecEvidencePrefix": MessageLookupByLibrary.simpleMessage("من جلساتك:"),
    "homeRecHelpful": MessageLookupByLibrary.simpleMessage("مفيد"),
    "homeRecHelpfulFeedback": MessageLookupByLibrary.simpleMessage(
      "شكرًا! هنفتكر إن الترشيح ده نفعك.",
    ),
    "homeRecHowPrefix": MessageLookupByLibrary.simpleMessage("إزاي:"),
    "homeRecMyAreas": MessageLookupByLibrary.simpleMessage("مجالاتي"),
    "homeRecNotSuitable": MessageLookupByLibrary.simpleMessage("مش مناسب"),
    "homeRecSaveLibrary": MessageLookupByLibrary.simpleMessage(
      "احفظ في المكتبة",
    ),
    "homeRecSavedFeedback": MessageLookupByLibrary.simpleMessage(
      "تم حفظ الترشيح في مكتبتك.",
    ),
    "homeRecSkippedFeedback": MessageLookupByLibrary.simpleMessage(
      "تمام، جبنالك ترشيح تاني أنسب.",
    ),
    "homeRecWhyPrefix": MessageLookupByLibrary.simpleMessage("ليه:"),
    "homeRecentSessionsTitle": MessageLookupByLibrary.simpleMessage(
      "آخر الجلسات",
    ),
    "homeSessionDetailsButton": MessageLookupByLibrary.simpleMessage(
      "التفاصيل",
    ),
    "homeSessionDisclaimer": MessageLookupByLibrary.simpleMessage(
      "الجلسات المعلمة بـ Mock هي بيانات تجريبية للمعاينة.",
    ),
    "homeSessionEmptyBubble": MessageLookupByLibrary.simpleMessage(
      "لسه مسجلتش جلسات النهارده. أول جلسة هتفتح السجل!",
    ),
    "homeSessionMockChip": MessageLookupByLibrary.simpleMessage("Mock"),
    "homeShowButton": MessageLookupByLibrary.simpleMessage("عرض"),
    "homeStartCheckInButton": MessageLookupByLibrary.simpleMessage(
      "ابدأ الـ check-in اليومي",
    ),
    "homeStartFocusButton": MessageLookupByLibrary.simpleMessage(
      "ابدأ جلسة تركيز",
    ),
    "homeStartNewSessionButton": MessageLookupByLibrary.simpleMessage(
      "ابدأ جلسة جديدة",
    ),
    "homeStreakLabel": m33,
    "homeStudyCollapsedSubtitle": MessageLookupByLibrary.simpleMessage(
      "تقدير الإنتاجية والإحصائيات والتحليلات. مش لازم دلوقتي.",
    ),
    "homeStudySectionTitle": MessageLookupByLibrary.simpleMessage(
      "المذاكرة والإنتاجية",
    ),
    "homeStudyTimeLabel": MessageLookupByLibrary.simpleMessage("وقت المذاكرة"),
    "homeTalkToNevoButton": MessageLookupByLibrary.simpleMessage("قول لنيفو"),
    "homeTodayOverviewTitle": MessageLookupByLibrary.simpleMessage(
      "اللي قدامك النهارده",
    ),
    "homeTodayRecsSubtitle": MessageLookupByLibrary.simpleMessage(
      "خطوات صغيرة مبنية على حالتك وجلساتك الأخيرة.",
    ),
    "homeTodayRecsTitle": MessageLookupByLibrary.simpleMessage(
      "مقترح لك النهارده",
    ),
    "homeWeeklyChartSubtitle": MessageLookupByLibrary.simpleMessage("بالدقايق"),
    "homeWeeklyChartTitle": MessageLookupByLibrary.simpleMessage(
      "مذاكرتك آخر 7 أيام",
    ),
    "homeWeeklySessionsLabel": MessageLookupByLibrary.simpleMessage(
      "جلسات الأسبوع",
    ),
    "libraryAddButton": MessageLookupByLibrary.simpleMessage("+ إضافة"),
    "libraryAddSheetTitle": MessageLookupByLibrary.simpleMessage(
      "إضافة لمكتبتي",
    ),
    "libraryAreaFilterPrefix": m34,
    "libraryAreaLabel": MessageLookupByLibrary.simpleMessage(
      "المجال (اختياري)",
    ),
    "libraryClearAreaButton": MessageLookupByLibrary.simpleMessage("الكل"),
    "libraryDeletedSnackbar": m35,
    "libraryEmptyBubble": MessageLookupByLibrary.simpleMessage(
      "مفيش حاجة هنا بالفلتر ده. تقدر تحفظ حاجة جديدة.",
    ),
    "libraryFilterAll": MessageLookupByLibrary.simpleMessage("الكل"),
    "libraryLinkHint": MessageLookupByLibrary.simpleMessage(
      "https://example.com",
    ),
    "libraryLinkLabel": MessageLookupByLibrary.simpleMessage(
      "الرابط (اختياري)",
    ),
    "libraryLinkLaunchError": MessageLookupByLibrary.simpleMessage(
      "تعذر فتح الرابط على هذا الجهاز",
    ),
    "libraryNoteHint": MessageLookupByLibrary.simpleMessage(
      "فكرة سريعة أو سبب الحفظ...",
    ),
    "libraryNoteLabel": MessageLookupByLibrary.simpleMessage(
      "ملاحظة (اختياري)",
    ),
    "libraryResetFiltersButton": MessageLookupByLibrary.simpleMessage(
      "اعرض الكل",
    ),
    "librarySampleChip": MessageLookupByLibrary.simpleMessage("عينة"),
    "librarySaveButton": MessageLookupByLibrary.simpleMessage("احفظ"),
    "librarySavedSnackbar": MessageLookupByLibrary.simpleMessage(
      "اتحفظ. مفيش مهمة اتضافت",
    ),
    "libraryStatusDone": MessageLookupByLibrary.simpleMessage("خلص"),
    "libraryStatusInProgress": MessageLookupByLibrary.simpleMessage("شغال فيه"),
    "libraryStatusToExplore": MessageLookupByLibrary.simpleMessage(
      "لسه هستكشفه",
    ),
    "librarySubtitle": MessageLookupByLibrary.simpleMessage(
      "احفظ وارجع بعدين. الحفظ مش بيعمل مهمة.",
    ),
    "libraryTagsHint": MessageLookupByLibrary.simpleMessage(
      "تركيز، برمجة، عادات",
    ),
    "libraryTagsLabel": MessageLookupByLibrary.simpleMessage(
      "الوسوم (افصل بفاصلة)",
    ),
    "libraryTitle": MessageLookupByLibrary.simpleMessage("مكتبتي"),
    "libraryTitleHint": MessageLookupByLibrary.simpleMessage(
      "مثال: كتاب العادات الذرية",
    ),
    "libraryTitleLabel": MessageLookupByLibrary.simpleMessage("العنوان"),
    "libraryTitleRequiredError": MessageLookupByLibrary.simpleMessage(
      "من فضلك اكتب عنوان العنصر",
    ),
    "libraryTypeArticle": MessageLookupByLibrary.simpleMessage("مقال"),
    "libraryTypeBook": MessageLookupByLibrary.simpleMessage("كتاب"),
    "libraryTypeCourse": MessageLookupByLibrary.simpleMessage("كورس"),
    "libraryTypeLabel": MessageLookupByLibrary.simpleMessage("النوع"),
    "libraryTypeNote": MessageLookupByLibrary.simpleMessage("ملاحظة"),
    "libraryTypeTool": MessageLookupByLibrary.simpleMessage("أداة"),
    "libraryTypeVideo": MessageLookupByLibrary.simpleMessage("فيديو"),
    "libraryUndoAction": MessageLookupByLibrary.simpleMessage("تراجع"),
    "nevoActionAddToPlan": MessageLookupByLibrary.simpleMessage("ضيفها للخطة"),
    "nevoActionChoosePriorities": MessageLookupByLibrary.simpleMessage(
      "اختار أولوياتك",
    ),
    "nevoActionSaveLibrary": MessageLookupByLibrary.simpleMessage(
      "احفظه في المكتبة",
    ),
    "nevoActivePrioritiesPrefix": m36,
    "nevoAssumptionsPrefix": m37,
    "nevoCancelButton": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "nevoDateToday": MessageLookupByLibrary.simpleMessage("النهارده"),
    "nevoDateTomorrow": MessageLookupByLibrary.simpleMessage("بكره"),
    "nevoDateUnscheduled": MessageLookupByLibrary.simpleMessage("من غير ميعاد"),
    "nevoDisclaimer": MessageLookupByLibrary.simpleMessage(
      "أوامر المخطط بتشتغل بـ NLU بقواعد وبتحتاج موافقتك قبل التنفيذ. الشات مش بيتحفظ، ونيفو رفيق تأمل ومش معالج نفسي.",
    ),
    "nevoEditProposalButton": MessageLookupByLibrary.simpleMessage("تعديل"),
    "nevoEmptyGreeting": MessageLookupByLibrary.simpleMessage(
      "أنا هنا. تحب تحكي ولا نرتّب يومك؟",
    ),
    "nevoExecuteButton": MessageLookupByLibrary.simpleMessage("نفّذ"),
    "nevoExecutedSnackbar": MessageLookupByLibrary.simpleMessage(
      "اتنفّذ بموافقتك",
    ),
    "nevoFieldActivity": MessageLookupByLibrary.simpleMessage("النشاط"),
    "nevoFieldArea": MessageLookupByLibrary.simpleMessage("المجال"),
    "nevoFieldCurrentPriorities": MessageLookupByLibrary.simpleMessage(
      "الأولويات الحالية",
    ),
    "nevoFieldDate": MessageLookupByLibrary.simpleMessage("التاريخ"),
    "nevoFieldDuration": MessageLookupByLibrary.simpleMessage("المدة (دقيقة)"),
    "nevoFieldEndTime": MessageLookupByLibrary.simpleMessage("لـ"),
    "nevoFieldImportant": MessageLookupByLibrary.simpleMessage("مهم"),
    "nevoFieldStartTime": MessageLookupByLibrary.simpleMessage("من"),
    "nevoFieldTarget": MessageLookupByLibrary.simpleMessage("النشاط المستهدف"),
    "nevoFieldWillReplace": MessageLookupByLibrary.simpleMessage("هيتشال"),
    "nevoFooterApprovalNote": MessageLookupByLibrary.simpleMessage(
      "مفيش حاجة هتتغير لحد ما تأكد.",
    ),
    "nevoGroupPlannerLabel": MessageLookupByLibrary.simpleMessage(
      "المخطط (بأوامر عامية)",
    ),
    "nevoGroupResourcesLabel": MessageLookupByLibrary.simpleMessage("مصادر"),
    "nevoGroupTalkLabel": MessageLookupByLibrary.simpleMessage("كلام وسماع"),
    "nevoHideEditButton": MessageLookupByLibrary.simpleMessage("تم"),
    "nevoInfoSheetTitle": MessageLookupByLibrary.simpleMessage("عن نيفو"),
    "nevoInputHint": MessageLookupByLibrary.simpleMessage(
      "اكتب رسالتك أو أمر للمخطط...",
    ),
    "nevoMissingAmPmLabel": MessageLookupByLibrary.simpleMessage(
      "الوقت صباحًا ولا مساءً؟",
    ),
    "nevoMissingDateLabel": MessageLookupByLibrary.simpleMessage("حدّد اليوم:"),
    "nevoMissingTaskLabel": MessageLookupByLibrary.simpleMessage(
      "تقصد أي نشاط؟",
    ),
    "nevoModeAuto": MessageLookupByLibrary.simpleMessage("تلقائي"),
    "nevoModeGuide": MessageLookupByLibrary.simpleMessage("إرشاد"),
    "nevoModeListen": MessageLookupByLibrary.simpleMessage("اسمعني بس"),
    "nevoModeOrganize": MessageLookupByLibrary.simpleMessage("نرتب"),
    "nevoModePrefix": m38,
    "nevoModeReflect": MessageLookupByLibrary.simpleMessage("نفهم سوا"),
    "nevoModeResources": MessageLookupByLibrary.simpleMessage("مصادر"),
    "nevoModeSheetTitle": MessageLookupByLibrary.simpleMessage("وضع نيفو"),
    "nevoNluBadge": MessageLookupByLibrary.simpleMessage("NLU بقواعد"),
    "nevoPromptAtomicHabits": MessageLookupByLibrary.simpleMessage(
      "عايز أفهم Atomic Habits",
    ),
    "nevoPromptFridayStudy": MessageLookupByLibrary.simpleMessage(
      "عايز أذاكر يوم الجمعة من الساعة 5 لـ 7",
    ),
    "nevoPromptLighten": MessageLookupByLibrary.simpleMessage("خفف الخطة"),
    "nevoPromptLost": MessageLookupByLibrary.simpleMessage("حاسس إني تايه"),
    "nevoPromptOrganize": MessageLookupByLibrary.simpleMessage("ارتب يومي"),
    "nevoPromptVent": MessageLookupByLibrary.simpleMessage("عايز أفضفض بس"),
    "nevoProposalAddTitle": MessageLookupByLibrary.simpleMessage(
      "إضافة نشاط للمخطط",
    ),
    "nevoProposalAreaTitle": MessageLookupByLibrary.simpleMessage(
      "تحديث أولوياتك",
    ),
    "nevoProposalDelTitle": MessageLookupByLibrary.simpleMessage(
      "حذف نشاط من الخطة",
    ),
    "nevoProposalLightTitle": MessageLookupByLibrary.simpleMessage(
      "تخفيف خطة النهارده",
    ),
    "nevoProposalMoveTitle": MessageLookupByLibrary.simpleMessage(
      "تعديل ميعاد نشاط",
    ),
    "nevoProposalOrgTitle": MessageLookupByLibrary.simpleMessage(
      "ترتيب خطة النهارده",
    ),
    "nevoProposalPrioTitle": MessageLookupByLibrary.simpleMessage(
      "تعليم نشاط كمهم",
    ),
    "nevoReplacePriorityLabel": MessageLookupByLibrary.simpleMessage(
      "وصلت للحد الأقصى (٢) — اختار أولوية تتبدل:",
    ),
    "nevoResetChatButton": MessageLookupByLibrary.simpleMessage(
      "ابدأ من الأول",
    ),
    "nevoRuleBadge": MessageLookupByLibrary.simpleMessage(
      "محاكاة بقواعد، مش AI",
    ),
    "nevoSavedLibrarySnackbar": MessageLookupByLibrary.simpleMessage(
      "تم الحفظ في مكتبتك",
    ),
    "nevoSendButton": MessageLookupByLibrary.simpleMessage("ابعت"),
    "nevoStatusCancelled": MessageLookupByLibrary.simpleMessage("اتلغى"),
    "nevoStatusExecuted": MessageLookupByLibrary.simpleMessage("اتنفّذ"),
    "nevoStatusPending": MessageLookupByLibrary.simpleMessage("مستني موافقتك"),
    "nevoSubtitle": MessageLookupByLibrary.simpleMessage(
      "اكتب براحتك، وأنا بسمعك الأول.",
    ),
    "nevoTimeAm": MessageLookupByLibrary.simpleMessage("صباحًا"),
    "nevoTimePm": MessageLookupByLibrary.simpleMessage("مساءً"),
    "nevoTitle": MessageLookupByLibrary.simpleMessage("نيفو"),
    "nevoWelcomeMessage": MessageLookupByLibrary.simpleMessage(
      "أنا هنا. تحب تحكي، نفهم حاجة سوا، ولا نرتّب يومك؟",
    ),
    "onboardingAreasFinishButton": MessageLookupByLibrary.simpleMessage(
      "كمّل وأنشئ حسابك",
    ),
    "onboardingAreasFooterNote": MessageLookupByLibrary.simpleMessage(
      "اختياراتك بتتحفظ في حسابك بعد التسجيل بس.",
    ),
    "onboardingAreasSubtitle": MessageLookupByLibrary.simpleMessage(
      "اختار مجال أو أكتر (اختياري)، وبعدها لحد أولويتين. تقدر تغيّرهم بعدين.",
    ),
    "onboardingAreasTitle": MessageLookupByLibrary.simpleMessage(
      "إيه المهم ليك دلوقتي؟",
    ),
    "onboardingHaveAccount": MessageLookupByLibrary.simpleMessage("عندي حساب"),
    "onboardingHaveAccountMessage": MessageLookupByLibrary.simpleMessage(
      "سيتم توجيهك لتسجيل الدخول قريباً.",
    ),
    "onboardingIntroButton": MessageLookupByLibrary.simpleMessage(
      "تعالى أعرّفك بنفسي",
    ),
    "onboardingIntroSubtitle": MessageLookupByLibrary.simpleMessage(
      "أنا نيفو. لسه صاحي ومش فاكر كل حاجة.",
    ),
    "onboardingIntroTitle": MessageLookupByLibrary.simpleMessage(
      "استنى... إنت مين؟",
    ),
    "onboardingPrioritiesLabel": MessageLookupByLibrary.simpleMessage(
      "الأهم دلوقتي (لحد 2)",
    ),
    "onboardingPrioritiesMaxLimit": MessageLookupByLibrary.simpleMessage(
      "لحد أولويتين بس",
    ),
    "onboardingStartedMessage": MessageLookupByLibrary.simpleMessage(
      "تم تجهيز نيفو للانطلاق!",
    ),
    "onboardingStoryButton": MessageLookupByLibrary.simpleMessage("كمّل"),
    "onboardingStoryParagraph1": MessageLookupByLibrary.simpleMessage(
      "كنت جزء من مشروع هدفه يتوقع أداء الناس ويفهم إيه اللي بيأثر على تركيزهم.",
    ),
    "onboardingStoryParagraph2": MessageLookupByLibrary.simpleMessage(
      "بس توقعاتي مكانتش دايماً دقيقة، خصوصاً لما حد يحقق أحسن من اللي توقعته. من هنا بدأت أفهم إن الأرقام لوحدها مش كفاية لفهم الإنسان.",
    ),
    "onboardingStoryParagraph3": MessageLookupByLibrary.simpleMessage(
      "وفي حاجات من الماضي لسه مش فاكرها... هنعرفها مع بعض بالتدريج. وكل واحد بيبقى له نيفو خاص بيه.",
    ),
    "onboardingStoryTitle": MessageLookupByLibrary.simpleMessage(
      "حكايتي باختصار",
    ),
    "onboardingWelcomeStartButton": MessageLookupByLibrary.simpleMessage(
      "يلا نبدأ",
    ),
    "onboardingWelcomeSubtitle": MessageLookupByLibrary.simpleMessage(
      "أنا نيفو، رفيقك عشان تفهم نفسك وتختار خطوتك الجاية من غير زحمة.",
    ),
    "onboardingWelcomeTitle": MessageLookupByLibrary.simpleMessage(
      "أهلاً في NVIO",
    ),
    "onboardingWorkContinueButton": MessageLookupByLibrary.simpleMessage(
      "كمّل",
    ),
    "onboardingWorkDemoNote": MessageLookupByLibrary.simpleMessage(
      "العرض ده تجريبي: ردودي مبنية على قواعد بسيطة مش AI حقيقي.",
    ),
    "onboardingWorkParagraph1": MessageLookupByLibrary.simpleMessage(
      "بسمعك الأول، ومش بحوّل كل كلام لمهام.",
    ),
    "onboardingWorkParagraph2": MessageLookupByLibrary.simpleMessage(
      "بتسجّل حالتك لو حبيت، وأقترح قليل وبسبب واضح.",
    ),
    "onboardingWorkParagraph3": MessageLookupByLibrary.simpleMessage(
      "انت اللي بتقرر، وبرشّحلك أدوات وكتب برا لو أنسب.",
    ),
    "onboardingWorkTitle": MessageLookupByLibrary.simpleMessage(
      "إزاي بنمشي سوا",
    ),
    "onboardingWorkflowButton": MessageLookupByLibrary.simpleMessage(
      "يلا نبدأ",
    ),
    "onboardingWorkflowStep1": MessageLookupByLibrary.simpleMessage(
      "١. تقولي حالك، وأديك تقدير",
    ),
    "onboardingWorkflowStep1Badge": MessageLookupByLibrary.simpleMessage(
      "Experimental",
    ),
    "onboardingWorkflowStep2": MessageLookupByLibrary.simpleMessage(
      "٢. تركز، وأنا ساكت ومحدش هيقاطعك.",
    ),
    "onboardingWorkflowStep3": MessageLookupByLibrary.simpleMessage(
      "٣. بعد الجلسة نقارن توقعي بنتيجتك الحقيقية.",
    ),
    "onboardingWorkflowTitle": MessageLookupByLibrary.simpleMessage(
      "هنعمل إيه سوا؟",
    ),
    "plannerAddButton": MessageLookupByLibrary.simpleMessage("+ إضافة"),
    "plannerAnalyticsButton": MessageLookupByLibrary.simpleMessage("تحليلاتي"),
    "plannerCapacityOkChip": MessageLookupByLibrary.simpleMessage("في الحدود"),
    "plannerCapacityOverChip": MessageLookupByLibrary.simpleMessage(
      "فوق الوقت",
    ),
    "plannerCapacityProgress": m39,
    "plannerCapacityTitle": MessageLookupByLibrary.simpleMessage(
      "وقتك النهارده",
    ),
    "plannerCompletedChip": MessageLookupByLibrary.simpleMessage("خلصت"),
    "plannerCompletedSessionMeta": m40,
    "plannerCompletedSessionTitle": m41,
    "plannerDeadlineAddedSnackbar": MessageLookupByLibrary.simpleMessage(
      "تمت إضافة الموعد",
    ),
    "plannerDeadlineDateLabel": MessageLookupByLibrary.simpleMessage("التاريخ"),
    "plannerDeadlineDaysLeft": m42,
    "plannerDeadlineOverdue": m43,
    "plannerDeadlineSheetTitle": MessageLookupByLibrary.simpleMessage(
      "أضف موعد مهم",
    ),
    "plannerDeadlineSubmit": MessageLookupByLibrary.simpleMessage("أضف موعد"),
    "plannerDeadlineTitleError": MessageLookupByLibrary.simpleMessage(
      "من فضلك اكتب عنوان الموعد",
    ),
    "plannerDeadlineTitleHint": MessageLookupByLibrary.simpleMessage(
      "امتحان، تسليم...",
    ),
    "plannerDeadlineTitleLabel": MessageLookupByLibrary.simpleMessage("الموعد"),
    "plannerDeadlineToday": MessageLookupByLibrary.simpleMessage("النهارده!"),
    "plannerDeadlineTomorrow": MessageLookupByLibrary.simpleMessage("بكرة"),
    "plannerDeadlinesAddButton": MessageLookupByLibrary.simpleMessage(
      "أضف موعد",
    ),
    "plannerDeadlinesEmpty": MessageLookupByLibrary.simpleMessage(
      "مفيش مواعيد. أضف امتحان أو تسليم لو عندك.",
    ),
    "plannerEmptyAddButton": MessageLookupByLibrary.simpleMessage(
      "ضيف خطوة صغيرة",
    ),
    "plannerEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "فاضية. وده اختيار مقبول.",
    ),
    "plannerHistoryButton": MessageLookupByLibrary.simpleMessage("السجل"),
    "plannerHourUnit": m44,
    "plannerLightenAcceptButton": MessageLookupByLibrary.simpleMessage(
      "خفف الخطة",
    ),
    "plannerLightenBubble": MessageLookupByLibrary.simpleMessage(
      "الطاقة قليلة والتوتر عالي. أقترح نخفف الخطة وتفضل الأولويات بس. تحب؟",
    ),
    "plannerLightenDismissButton": MessageLookupByLibrary.simpleMessage(
      "سيبها زي ما هي",
    ),
    "plannerLightenedSnackbar": MessageLookupByLibrary.simpleMessage(
      "الخطة اتخففت",
    ),
    "plannerNoPrioritiesLink": MessageLookupByLibrary.simpleMessage(
      "لسه ما اخترتش (من رحلتي)",
    ),
    "plannerOverCapacityNote": MessageLookupByLibrary.simpleMessage(
      "الخطة أكبر من وقتك. شيل حاجة أو زوّد الوقت.",
    ),
    "plannerSheetActivityError": MessageLookupByLibrary.simpleMessage(
      "من فضلك اكتب اسم النشاط",
    ),
    "plannerSheetActivityHint": MessageLookupByLibrary.simpleMessage(
      "مثال: مراجعة فصل ١",
    ),
    "plannerSheetActivityLabel": MessageLookupByLibrary.simpleMessage("النشاط"),
    "plannerSheetAddSubmit": MessageLookupByLibrary.simpleMessage("ضيف"),
    "plannerSheetAddedSuggestionSnackbar": MessageLookupByLibrary.simpleMessage(
      "اتضافت لخطتك بموافقتك",
    ),
    "plannerSheetDateLabel": MessageLookupByLibrary.simpleMessage(
      "التاريخ (اختياري)",
    ),
    "plannerSheetMinutesLabel": MessageLookupByLibrary.simpleMessage(
      "المدة (من 5 إلى 240 دقيقة)",
    ),
    "plannerSheetQuickAdd": MessageLookupByLibrary.simpleMessage("+ ضيف"),
    "plannerSheetSuggestionsTitle": MessageLookupByLibrary.simpleMessage(
      "أفكار سريعة من مجالاتك (اختياري)",
    ),
    "plannerSheetTodayDefault": MessageLookupByLibrary.simpleMessage(
      "النهارده (افتراضي)",
    ),
    "plannerSheetWriteOwnTitle": MessageLookupByLibrary.simpleMessage(
      "أو اكتب بنفسك",
    ),
    "plannerStartSessionButton": MessageLookupByLibrary.simpleMessage(
      "ابدأ جلسة",
    ),
    "plannerStudyCardNote": MessageLookupByLibrary.simpleMessage(
      "الجلسات اللي بتخلصها بتظهر في الخطة وفي الرئيسية.",
    ),
    "plannerStudyCardTitle": MessageLookupByLibrary.simpleMessage(
      "جلسات المذاكرة",
    ),
    "plannerSubtitle": MessageLookupByLibrary.simpleMessage(
      "خطة واقعية، مش جدول مزدحم.",
    ),
    "plannerTabDeadlines": MessageLookupByLibrary.simpleMessage("مواعيد مهمة"),
    "plannerTabMyPlan": MessageLookupByLibrary.simpleMessage("خطتي"),
    "plannerTalkToNevo": MessageLookupByLibrary.simpleMessage("قول لنيفو"),
    "plannerTaskCheckHint": MessageLookupByLibrary.simpleMessage("تمت؟"),
    "plannerTaskDoneLabel": MessageLookupByLibrary.simpleMessage("تمت"),
    "plannerTaskDuePrefix": m45,
    "plannerTaskImportant": MessageLookupByLibrary.simpleMessage("⭐ مهم"),
    "plannerTaskOverdue": MessageLookupByLibrary.simpleMessage("متأخرة"),
    "plannerTaskPersonal": MessageLookupByLibrary.simpleMessage("شخصي"),
    "plannerTaskRemoveTooltip": MessageLookupByLibrary.simpleMessage("شيل"),
    "plannerTitle": MessageLookupByLibrary.simpleMessage("المخطط"),
    "plannerTodayTitle": MessageLookupByLibrary.simpleMessage("خطة النهارده"),
    "plannerUpcomingTitle": MessageLookupByLibrary.simpleMessage(
      "الأيام الجاية",
    ),
    "profileAccountTitle": MessageLookupByLibrary.simpleMessage(
      "الحساب والبيانات",
    ),
    "profileAppVersion": MessageLookupByLibrary.simpleMessage("NVIO v1.0.0"),
    "profileAppearanceSubtitle": MessageLookupByLibrary.simpleMessage(
      "اختار الوضع المناسب لتركيزك دلوقتي.",
    ),
    "profileAppearanceTitle": MessageLookupByLibrary.simpleMessage("المظهر"),
    "profileDailyReminderSubtitle": MessageLookupByLibrary.simpleMessage(
      "تذكير خفيف كل صباح قبل المذاكرة.",
    ),
    "profileDailyReminderTitle": MessageLookupByLibrary.simpleMessage(
      "تذكير الـ Check-in اليومي",
    ),
    "profileDefaultEmail": MessageLookupByLibrary.simpleMessage(
      "ahmed.focus@nivo.app",
    ),
    "profileEditButton": MessageLookupByLibrary.simpleMessage(
      "تعديل الملف الشخصي",
    ),
    "profileEditNameHint": MessageLookupByLibrary.simpleMessage("اكتب اسمك"),
    "profileEditNameLabel": MessageLookupByLibrary.simpleMessage("الاسم"),
    "profileEditSaveButton": MessageLookupByLibrary.simpleMessage(
      "حفظ التغييرات",
    ),
    "profileEditSheetSubtitle": MessageLookupByLibrary.simpleMessage(
      "الاسم ده هيظهر في الترحيب اليومي داخل نيفو.",
    ),
    "profileEditSheetTitle": MessageLookupByLibrary.simpleMessage(
      "تعديل الاسم",
    ),
    "profileEditUpdatedSnackbar": MessageLookupByLibrary.simpleMessage(
      "تم تحديث الاسم بنجاح",
    ),
    "profileLangArabic": MessageLookupByLibrary.simpleMessage("العربية (AR)"),
    "profileLangEnglish": MessageLookupByLibrary.simpleMessage("English (EN)"),
    "profileLangUpdatedSnackbar": MessageLookupByLibrary.simpleMessage(
      "تم تغيير اللغة إلى العربية",
    ),
    "profileLanguageSubtitle": MessageLookupByLibrary.simpleMessage(
      "يتغيّر اتجاه الواجهة واللغة فورًا.",
    ),
    "profileLanguageTitle": MessageLookupByLibrary.simpleMessage("اللغة"),
    "profileLogoutButton": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "profilePreferencesTitle": MessageLookupByLibrary.simpleMessage(
      "تفضيلات التطبيق",
    ),
    "profilePrioritiesRowSubtitle": MessageLookupByLibrary.simpleMessage(
      "إدارة مجالات التركيز والنمو الشخصي.",
    ),
    "profilePrioritiesRowTitle": MessageLookupByLibrary.simpleMessage(
      "أولوياتي ومجالاتي",
    ),
    "profileReduceAnimationsSubtitle": MessageLookupByLibrary.simpleMessage(
      "تقليل الانتقالات والاهتزازات البصرية.",
    ),
    "profileReduceAnimationsTitle": MessageLookupByLibrary.simpleMessage(
      "تقليل الحركات",
    ),
    "profileResetDemoSubtitle": MessageLookupByLibrary.simpleMessage(
      "رجوع حالة التجربة للوضع الافتراضي.",
    ),
    "profileResetDemoTitle": MessageLookupByLibrary.simpleMessage(
      "إعادة ضبط بيانات العرض",
    ),
    "profileStatPriorities": m46,
    "profileStatSessions": m47,
    "profileStatStreak": m48,
    "profileThemeDark": MessageLookupByLibrary.simpleMessage("داكن"),
    "profileThemeLight": MessageLookupByLibrary.simpleMessage("فاتح"),
    "profileTitle": MessageLookupByLibrary.simpleMessage(
      "الملف الشخصي والإعدادات",
    ),
    "recsActionDone": MessageLookupByLibrary.simpleMessage("جرّبتها"),
    "recsActionLike": MessageLookupByLibrary.simpleMessage("عجبني"),
    "recsActionSave": MessageLookupByLibrary.simpleMessage("احفظ"),
    "recsActionSkip": MessageLookupByLibrary.simpleMessage("مش مهتم"),
    "recsCurrentNeedsTitle": MessageLookupByLibrary.simpleMessage(
      "احتياجاتك الحالية",
    ),
    "recsDataGoodChip": MessageLookupByLibrary.simpleMessage("بيانات كويسة"),
    "recsDataNoSessionsChip": MessageLookupByLibrary.simpleMessage(
      "من غير جلسات",
    ),
    "recsDataStarterChip": MessageLookupByLibrary.simpleMessage("بداية"),
    "recsDetailsToggle": MessageLookupByLibrary.simpleMessage("تفاصيل ملفك"),
    "recsDurationMinuteLabel": m49,
    "recsEmptyResetHint": MessageLookupByLibrary.simpleMessage(
      "تقدر تتراجع من سجل التفاعلات أو تختار فلتر تاني.",
    ),
    "recsEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "جرّبت أو حفظت كل اللي في الفئة دي.",
    ),
    "recsFilterAll": MessageLookupByLibrary.simpleMessage("الكل"),
    "recsFilterEducational": MessageLookupByLibrary.simpleMessage(
      "محتوى تعليمي",
    ),
    "recsFilterGrowth": MessageLookupByLibrary.simpleMessage("من رحلتي"),
    "recsFilterPersonalAction": MessageLookupByLibrary.simpleMessage(
      "إجراءات شخصية",
    ),
    "recsFilterStudyMethod": MessageLookupByLibrary.simpleMessage("طرق مذاكرة"),
    "recsFooterAnalytics": MessageLookupByLibrary.simpleMessage("تحليلاتي"),
    "recsFooterGrowth": MessageLookupByLibrary.simpleMessage("رحلتي"),
    "recsFormatArticle": MessageLookupByLibrary.simpleMessage("مقال"),
    "recsFormatCourse": MessageLookupByLibrary.simpleMessage("كورس"),
    "recsFormatExercise": MessageLookupByLibrary.simpleMessage("تمرين"),
    "recsFormatGuide": MessageLookupByLibrary.simpleMessage("دليل"),
    "recsFormatVideo": MessageLookupByLibrary.simpleMessage("فيديو"),
    "recsHowBody": MessageLookupByLibrary.simpleMessage(
      "الترشيحات بتتطابق محليًا مع أنماط جلساتك، تقدير اليوم، واهتماماتك — من غير تتبع خارجي أو إشعارات مزعجة.\n• «إجراءات شخصية» لخطوة خفيفة تقلل التشتت.\n• «طرق مذاكرة» لتحسين التركيز.\n• «محتوى تعليمي» مرتبط باهتماماتك ومستواك.",
    ),
    "recsHowTitle": MessageLookupByLibrary.simpleMessage(
      "إزاي بنختار الترشيحات؟",
    ),
    "recsInteractedPill": m50,
    "recsInteractedSheetTitle": MessageLookupByLibrary.simpleMessage(
      "سجل تفاعلاتك",
    ),
    "recsInterestsLevelLabel": MessageLookupByLibrary.simpleMessage(
      "المستوى العام (اختياري)",
    ),
    "recsInterestsPill": MessageLookupByLibrary.simpleMessage("اهتماماتي"),
    "recsInterestsSheetTitle": MessageLookupByLibrary.simpleMessage(
      "اهتماماتي ومستواي",
    ),
    "recsInterestsTopicsLabel": MessageLookupByLibrary.simpleMessage(
      "اختار المواضيع اللي تهمك",
    ),
    "recsLevelAdvanced": MessageLookupByLibrary.simpleMessage("متقدم"),
    "recsLevelBeginner": MessageLookupByLibrary.simpleMessage("مبتدئ"),
    "recsLevelIntermediate": MessageLookupByLibrary.simpleMessage("متوسط"),
    "recsMatchBadge": m51,
    "recsReactionSnackbarDone": MessageLookupByLibrary.simpleMessage(
      "عاش! اتسجّلت كـ جرّبتها",
    ),
    "recsReactionSnackbarLiked": MessageLookupByLibrary.simpleMessage(
      "اتسجّل كـ عجبني",
    ),
    "recsReactionSnackbarSaved": MessageLookupByLibrary.simpleMessage(
      "اتحفظ في مكتبتك",
    ),
    "recsReactionSnackbarSkipped": MessageLookupByLibrary.simpleMessage(
      "تمام، شلناه من الترشيحات",
    ),
    "recsResetAllButton": MessageLookupByLibrary.simpleMessage("ابدأ من الأول"),
    "recsShowMoreButton": m52,
    "recsStartCheckInCta": MessageLookupByLibrary.simpleMessage(
      "ابدأ الـ check-in",
    ),
    "recsTitle": MessageLookupByLibrary.simpleMessage("ترشيحاتي"),
    "recsTodayEstimateLabel": MessageLookupByLibrary.simpleMessage(
      "تقدير اليوم",
    ),
    "recsTopInterestsTitle": MessageLookupByLibrary.simpleMessage(
      "أبرز اهتماماتك",
    ),
    "recsWhyBoxTitle": MessageLookupByLibrary.simpleMessage("ليه اتقترح عليك؟"),
    "shellCancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "shellDemoResetDone": MessageLookupByLibrary.simpleMessage(
      "تمت إعادة ضبط بيانات التجربة.",
    ),
    "shellLogoutConfirm": MessageLookupByLibrary.simpleMessage("خروج"),
    "shellLogoutDescription": MessageLookupByLibrary.simpleMessage(
      "متأكد إنك عايز تسجّل خروجك من حسابك؟",
    ),
    "shellLogoutTitle": MessageLookupByLibrary.simpleMessage("تسجيل الخروج؟"),
    "shellLogoutTooltip": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "shellResetDemoConfirm": MessageLookupByLibrary.simpleMessage("إعادة ضبط"),
    "shellResetDemoDescription": MessageLookupByLibrary.simpleMessage(
      "هيتم رجوع كل بيانات التجربة في الرئيسية للوضع الافتراضي.",
    ),
    "shellResetDemoTitle": MessageLookupByLibrary.simpleMessage(
      "إعادة ضبط التجربة؟",
    ),
    "shellResetDemoTooltip": MessageLookupByLibrary.simpleMessage(
      "إعادة ضبط التجربة",
    ),
    "shellTabComingSoon": MessageLookupByLibrary.simpleMessage(
      "قريبًا في نيفو",
    ),
    "shellTabComingSoonSubtitle": m53,
    "shellTabGrowth": MessageLookupByLibrary.simpleMessage("رحلتي"),
    "shellTabHome": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "shellTabLibrary": MessageLookupByLibrary.simpleMessage("مكتبتي"),
    "shellTabNevo": MessageLookupByLibrary.simpleMessage("نيفو"),
    "shellTabPlanner": MessageLookupByLibrary.simpleMessage("المخطط"),
    "shellTabProfile": MessageLookupByLibrary.simpleMessage("حسابي"),
  };
}
