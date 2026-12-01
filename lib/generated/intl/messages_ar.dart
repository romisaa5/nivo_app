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

  static String m0(name) => "أهلاً بيك يا ${name}! تم تسجيل الدخول بنجاح.";

  static String m1(hours) => "${hours} س";

  static String m2(duration) => "المدة الفعلية: ${duration}";

  static String m3(actual, planned) => "الفعلي: ${actual} من ${planned}";

  static String m4(score) => "Experimental ${score}/100";

  static String m5(count) => "${count} د";

  static String m6(count) => "${count} ث";

  static String m7(goal) => "هدف واضح: ${goal}";

  static String m8(remaining, current, target) =>
      "كمل ${remaining} جلسات كمان عشان تفتح أنماط تركيزك (${current} من ${target}).";

  static String m9(count) => "خلصت ${count} جلسات تركيز النهارده";

  static String m10(minutes) => "${minutes} د";

  static String m11(avg) => "${avg} / 5";

  static String m12(done, total) => "${done} من ${total}";

  static String m13(name) => "أهلاً، ${name}";

  static String m14(hours, minutes) => "${hours}س ${minutes}د";

  static String m15(hours) => "موبايل أمس ${hours}h";

  static String m16(hours) => "نوم ${hours}h";

  static String m17(level) => "توتر ${level}/5";

  static String m18(hours) => "مذاكرة مخططة ${hours}h";

  static String m19(count) => "و${count} كمان في المخطط. مش لازم كلهم.";

  static String m20(title, days) => "أقرب موعد: ${title} (باقي ${days} يوم)";

  static String m21(days) => "${days} أيام مذاكرة ورا بعض";

  static String m22(priorities) => "أولوياتك: ${priorities}.";

  static String m23(text) => "افتراضات: ${text}";

  static String m24(mode) => "الوضع: ${mode}";

  static String m25(count) => "${count} أولويات";

  static String m26(count) => "${count} جلسات";

  static String m27(days) => "${days} أيام streak";

  static String m28(tab) => "شاشة ${tab} قيد التجهيز حاليًا.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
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
    "authLoginSuccessMessage": m0,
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
    "checkInBubbleHighStress": MessageLookupByLibrary.simpleMessage(
      "التوتر عالي شوية — ابدأ بأسهل مهمة عشان تدخل في المود.",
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
    "checkInHoursUnit": m1,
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
    "focusAbandonDurationLabel": m2,
    "focusAbandonNote": MessageLookupByLibrary.simpleMessage(
      "تسجيل الجلسة المتوقفة بيساعد نيفو يفهم إيه اللي بيقطع تركيزك من غير أي لوم.",
    ),
    "focusAbandonTitle": MessageLookupByLibrary.simpleMessage("وقّفت الجلسة"),
    "focusAbandonedChip": MessageLookupByLibrary.simpleMessage("متوقفة"),
    "focusActualVsPlanned": m3,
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
    "focusEstimateChip": m4,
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
    "focusMinutesShort": m5,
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
    "focusSecondsShort": m6,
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
    "focusSetupBubbleWithGoal": m7,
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
    "homeAllHistoryButton": MessageLookupByLibrary.simpleMessage("كل السجل"),
    "homeAllRecsButton": MessageLookupByLibrary.simpleMessage("كل الترشيحات"),
    "homeAnalyticsLockedText": m8,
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
      "جاوب على ٤ أسئلة سريعة عن نومك وتوترك وخطتك النهارده عشان نطلعلك تقدير تجريبي.",
    ),
    "homeCompletedSessionsToday": m9,
    "homeDefaultUserName": MessageLookupByLibrary.simpleMessage("أحمد"),
    "homeDemoChip": MessageLookupByLibrary.simpleMessage("Demo"),
    "homeDurationMinutes": m10,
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
    "homeFocusRatio": m11,
    "homeGoalsAchievedLabel": MessageLookupByLibrary.simpleMessage(
      "أهداف اتحققت",
    ),
    "homeGoalsRatio": m12,
    "homeGreeting": m13,
    "homeHideButton": MessageLookupByLibrary.simpleMessage("إخفاء"),
    "homeHoursMinutes": m14,
    "homeMentalLoadLabel": MessageLookupByLibrary.simpleMessage(
      "الحِمل الذهني",
    ),
    "homeMentalLoadLegend": MessageLookupByLibrary.simpleMessage(
      "1 خفيف — 5 زحمة جدًا",
    ),
    "homeMentalLoadToggle": MessageLookupByLibrary.simpleMessage(
      "زوّد: الحِمل الذهني (اختياري)",
    ),
    "homeMetricPhone": m15,
    "homeMetricSleep": m16,
    "homeMetricStress": m17,
    "homeMetricStudy": m18,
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
    "homeMoreTasksNote": m19,
    "homeNearestDeadline": m20,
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
    "homeStreakLabel": m21,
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
    "nevoActionAddToPlan": MessageLookupByLibrary.simpleMessage("ضيفها للخطة"),
    "nevoActionChoosePriorities": MessageLookupByLibrary.simpleMessage(
      "اختار أولوياتك",
    ),
    "nevoActionSaveLibrary": MessageLookupByLibrary.simpleMessage(
      "احفظه في المكتبة",
    ),
    "nevoActivePrioritiesPrefix": m22,
    "nevoAssumptionsPrefix": m23,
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
    "nevoModePrefix": m24,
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
    "profileStatPriorities": m25,
    "profileStatSessions": m26,
    "profileStatStreak": m27,
    "profileThemeDark": MessageLookupByLibrary.simpleMessage("داكن"),
    "profileThemeLight": MessageLookupByLibrary.simpleMessage("فاتح"),
    "profileTitle": MessageLookupByLibrary.simpleMessage(
      "الملف الشخصي والإعدادات",
    ),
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
    "shellTabComingSoonSubtitle": m28,
    "shellTabGrowth": MessageLookupByLibrary.simpleMessage("رحلتي"),
    "shellTabHome": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "shellTabLibrary": MessageLookupByLibrary.simpleMessage("مكتبتي"),
    "shellTabNevo": MessageLookupByLibrary.simpleMessage("نيفو"),
    "shellTabPlanner": MessageLookupByLibrary.simpleMessage("المخطط"),
    "shellTabProfile": MessageLookupByLibrary.simpleMessage("حسابي"),
  };
}
