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

  static String m2(remaining, current, target) =>
      "كمل ${remaining} جلسات كمان عشان تفتح أنماط تركيزك (${current} من ${target}).";

  static String m3(count) => "خلصت ${count} جلسات تركيز النهارده";

  static String m4(minutes) => "${minutes} د";

  static String m5(avg) => "${avg} / 5";

  static String m6(done, total) => "${done} من ${total}";

  static String m7(name) => "أهلاً، ${name}";

  static String m8(hours, minutes) => "${hours}س ${minutes}د";

  static String m9(hours) => "موبايل أمس ${hours}h";

  static String m10(hours) => "نوم ${hours}h";

  static String m11(level) => "توتر ${level}/5";

  static String m12(hours) => "مذاكرة مخططة ${hours}h";

  static String m13(count) => "و${count} كمان في المخطط. مش لازم كلهم.";

  static String m14(title, days) => "أقرب موعد: ${title} (باقي ${days} يوم)";

  static String m15(days) => "${days} أيام مذاكرة ورا بعض";

  static String m16(tab) => "شاشة ${tab} قيد التجهيز حاليًا.";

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
    "homeAllHistoryButton": MessageLookupByLibrary.simpleMessage("كل السجل"),
    "homeAllRecsButton": MessageLookupByLibrary.simpleMessage("كل الترشيحات"),
    "homeAnalyticsLockedText": m2,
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
    "homeCompletedSessionsToday": m3,
    "homeDefaultUserName": MessageLookupByLibrary.simpleMessage("أحمد"),
    "homeDemoChip": MessageLookupByLibrary.simpleMessage("Demo"),
    "homeDurationMinutes": m4,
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
    "homeFocusRatio": m5,
    "homeGoalsAchievedLabel": MessageLookupByLibrary.simpleMessage(
      "أهداف اتحققت",
    ),
    "homeGoalsRatio": m6,
    "homeGreeting": m7,
    "homeHideButton": MessageLookupByLibrary.simpleMessage("إخفاء"),
    "homeHoursMinutes": m8,
    "homeMentalLoadLabel": MessageLookupByLibrary.simpleMessage(
      "الحِمل الذهني",
    ),
    "homeMentalLoadLegend": MessageLookupByLibrary.simpleMessage(
      "1 خفيف — 5 زحمة جدًا",
    ),
    "homeMentalLoadToggle": MessageLookupByLibrary.simpleMessage(
      "زوّد: الحِمل الذهني (اختياري)",
    ),
    "homeMetricPhone": m9,
    "homeMetricSleep": m10,
    "homeMetricStress": m11,
    "homeMetricStudy": m12,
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
    "homeMoreTasksNote": m13,
    "homeNearestDeadline": m14,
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
    "homeStreakLabel": m15,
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
    "shellTabComingSoonSubtitle": m16,
    "shellTabGrowth": MessageLookupByLibrary.simpleMessage("رحلتي"),
    "shellTabHome": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "shellTabLibrary": MessageLookupByLibrary.simpleMessage("مكتبتي"),
    "shellTabNevo": MessageLookupByLibrary.simpleMessage("نيفو"),
    "shellTabPlanner": MessageLookupByLibrary.simpleMessage("المخطط"),
  };
}
