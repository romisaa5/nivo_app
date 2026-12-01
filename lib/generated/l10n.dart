// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `استنى... إنت مين؟`
  String get onboardingIntroTitle {
    return Intl.message(
      'استنى... إنت مين؟',
      name: 'onboardingIntroTitle',
      desc: '',
      args: [],
    );
  }

  /// `أنا نيفو. لسه صاحي ومش فاكر كل حاجة.`
  String get onboardingIntroSubtitle {
    return Intl.message(
      'أنا نيفو. لسه صاحي ومش فاكر كل حاجة.',
      name: 'onboardingIntroSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `تعالى أعرّفك بنفسي`
  String get onboardingIntroButton {
    return Intl.message(
      'تعالى أعرّفك بنفسي',
      name: 'onboardingIntroButton',
      desc: '',
      args: [],
    );
  }

  /// `عندي حساب`
  String get onboardingHaveAccount {
    return Intl.message(
      'عندي حساب',
      name: 'onboardingHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `حكايتي باختصار`
  String get onboardingStoryTitle {
    return Intl.message(
      'حكايتي باختصار',
      name: 'onboardingStoryTitle',
      desc: '',
      args: [],
    );
  }

  /// `كنت جزء من مشروع هدفه يتوقع أداء الناس ويفهم إيه اللي بيأثر على تركيزهم.`
  String get onboardingStoryParagraph1 {
    return Intl.message(
      'كنت جزء من مشروع هدفه يتوقع أداء الناس ويفهم إيه اللي بيأثر على تركيزهم.',
      name: 'onboardingStoryParagraph1',
      desc: '',
      args: [],
    );
  }

  /// `بس توقعاتي مكانتش دايماً دقيقة، خصوصاً لما حد يحقق أحسن من اللي توقعته. من هنا بدأت أفهم إن الأرقام لوحدها مش كفاية لفهم الإنسان.`
  String get onboardingStoryParagraph2 {
    return Intl.message(
      'بس توقعاتي مكانتش دايماً دقيقة، خصوصاً لما حد يحقق أحسن من اللي توقعته. من هنا بدأت أفهم إن الأرقام لوحدها مش كفاية لفهم الإنسان.',
      name: 'onboardingStoryParagraph2',
      desc: '',
      args: [],
    );
  }

  /// `وفي حاجات من الماضي لسه مش فاكرها... هنعرفها مع بعض بالتدريج. وكل واحد بيبقى له نيفو خاص بيه.`
  String get onboardingStoryParagraph3 {
    return Intl.message(
      'وفي حاجات من الماضي لسه مش فاكرها... هنعرفها مع بعض بالتدريج. وكل واحد بيبقى له نيفو خاص بيه.',
      name: 'onboardingStoryParagraph3',
      desc: '',
      args: [],
    );
  }

  /// `كمّل`
  String get onboardingStoryButton {
    return Intl.message(
      'كمّل',
      name: 'onboardingStoryButton',
      desc: '',
      args: [],
    );
  }

  /// `هنعمل إيه سوا؟`
  String get onboardingWorkflowTitle {
    return Intl.message(
      'هنعمل إيه سوا؟',
      name: 'onboardingWorkflowTitle',
      desc: '',
      args: [],
    );
  }

  /// `١. تقولي حالك، وأديك تقدير`
  String get onboardingWorkflowStep1 {
    return Intl.message(
      '١. تقولي حالك، وأديك تقدير',
      name: 'onboardingWorkflowStep1',
      desc: '',
      args: [],
    );
  }

  /// `Experimental`
  String get onboardingWorkflowStep1Badge {
    return Intl.message(
      'Experimental',
      name: 'onboardingWorkflowStep1Badge',
      desc: '',
      args: [],
    );
  }

  /// `٢. تركز، وأنا ساكت ومحدش هيقاطعك.`
  String get onboardingWorkflowStep2 {
    return Intl.message(
      '٢. تركز، وأنا ساكت ومحدش هيقاطعك.',
      name: 'onboardingWorkflowStep2',
      desc: '',
      args: [],
    );
  }

  /// `٣. بعد الجلسة نقارن توقعي بنتيجتك الحقيقية.`
  String get onboardingWorkflowStep3 {
    return Intl.message(
      '٣. بعد الجلسة نقارن توقعي بنتيجتك الحقيقية.',
      name: 'onboardingWorkflowStep3',
      desc: '',
      args: [],
    );
  }

  /// `يلا نبدأ`
  String get onboardingWorkflowButton {
    return Intl.message(
      'يلا نبدأ',
      name: 'onboardingWorkflowButton',
      desc: '',
      args: [],
    );
  }

  /// `تم تجهيز نيفو للانطلاق!`
  String get onboardingStartedMessage {
    return Intl.message(
      'تم تجهيز نيفو للانطلاق!',
      name: 'onboardingStartedMessage',
      desc: '',
      args: [],
    );
  }

  /// `سيتم توجيهك لتسجيل الدخول قريباً.`
  String get onboardingHaveAccountMessage {
    return Intl.message(
      'سيتم توجيهك لتسجيل الدخول قريباً.',
      name: 'onboardingHaveAccountMessage',
      desc: '',
      args: [],
    );
  }

  /// `NIVO`
  String get authBrandName {
    return Intl.message('NIVO', name: 'authBrandName', desc: '', args: []);
  }

  /// `قولّي إنت مين عشان أعرفك.`
  String get authCreateAccountBubble {
    return Intl.message(
      'قولّي إنت مين عشان أعرفك.',
      name: 'authCreateAccountBubble',
      desc: '',
      args: [],
    );
  }

  /// `إنشاء حساب جديد`
  String get authCreateAccountTitle {
    return Intl.message(
      'إنشاء حساب جديد',
      name: 'authCreateAccountTitle',
      desc: '',
      args: [],
    );
  }

  /// `سجّل جلسات مذاكرتك واكتشف أنماط تركيزك.`
  String get authCreateAccountSubtitle {
    return Intl.message(
      'سجّل جلسات مذاكرتك واكتشف أنماط تركيزك.',
      name: 'authCreateAccountSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `الاسم الكامل`
  String get authFullNameLabel {
    return Intl.message(
      'الاسم الكامل',
      name: 'authFullNameLabel',
      desc: '',
      args: [],
    );
  }

  /// `ايمان احمد جبر`
  String get authFullNameHint {
    return Intl.message(
      'ايمان احمد جبر',
      name: 'authFullNameHint',
      desc: '',
      args: [],
    );
  }

  /// `البريد الإلكتروني أو اسم المستخدم`
  String get authEmailLabel {
    return Intl.message(
      'البريد الإلكتروني أو اسم المستخدم',
      name: 'authEmailLabel',
      desc: '',
      args: [],
    );
  }

  /// `eman_focus@example.com`
  String get authCreateEmailHint {
    return Intl.message(
      'eman_focus@example.com',
      name: 'authCreateEmailHint',
      desc: '',
      args: [],
    );
  }

  /// `كلمة المرور`
  String get authPasswordLabel {
    return Intl.message(
      'كلمة المرور',
      name: 'authPasswordLabel',
      desc: '',
      args: [],
    );
  }

  /// `••••••••••`
  String get authPasswordHint {
    return Intl.message(
      '••••••••••',
      name: 'authPasswordHint',
      desc: '',
      args: [],
    );
  }

  /// `إنشاء الحساب`
  String get authCreateAccountButton {
    return Intl.message(
      'إنشاء الحساب',
      name: 'authCreateAccountButton',
      desc: '',
      args: [],
    );
  }

  /// `الدخول بحساب Google (تجريبي)`
  String get authGoogleBetaButton {
    return Intl.message(
      'الدخول بحساب Google (تجريبي)',
      name: 'authGoogleBetaButton',
      desc: '',
      args: [],
    );
  }

  /// `تسجيل الدخول بحساب Google (تجريبي) قيد التجهيز حالياً.`
  String get authGoogleBetaUnavailable {
    return Intl.message(
      'تسجيل الدخول بحساب Google (تجريبي) قيد التجهيز حالياً.',
      name: 'authGoogleBetaUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `عندك حساب؟ `
  String get authHaveAccountPrompt {
    return Intl.message(
      'عندك حساب؟ ',
      name: 'authHaveAccountPrompt',
      desc: '',
      args: [],
    );
  }

  /// `سجّل دخولك`
  String get authSignInLink {
    return Intl.message(
      'سجّل دخولك',
      name: 'authSignInLink',
      desc: '',
      args: [],
    );
  }

  /// `رجعتلي! نيفو بتاعك كان مستنيك.`
  String get authLoginBubble {
    return Intl.message(
      'رجعتلي! نيفو بتاعك كان مستنيك.',
      name: 'authLoginBubble',
      desc: '',
      args: [],
    );
  }

  /// `أهلاً بعودتك`
  String get authLoginTitle {
    return Intl.message(
      'أهلاً بعودتك',
      name: 'authLoginTitle',
      desc: '',
      args: [],
    );
  }

  /// `سجّل دخولك وكمّل مذاكرتك.`
  String get authLoginSubtitle {
    return Intl.message(
      'سجّل دخولك وكمّل مذاكرتك.',
      name: 'authLoginSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `name@example.com`
  String get authLoginEmailHint {
    return Intl.message(
      'name@example.com',
      name: 'authLoginEmailHint',
      desc: '',
      args: [],
    );
  }

  /// `تسجيل الدخول`
  String get authLoginButton {
    return Intl.message(
      'تسجيل الدخول',
      name: 'authLoginButton',
      desc: '',
      args: [],
    );
  }

  /// `أول مرة هنا؟ `
  String get authFirstTimePrompt {
    return Intl.message(
      'أول مرة هنا؟ ',
      name: 'authFirstTimePrompt',
      desc: '',
      args: [],
    );
  }

  /// `أنشئ حساب`
  String get authCreateAccountLink {
    return Intl.message(
      'أنشئ حساب',
      name: 'authCreateAccountLink',
      desc: '',
      args: [],
    );
  }

  /// `من فضلك اكتب اسمك الكامل`
  String get authNameRequiredError {
    return Intl.message(
      'من فضلك اكتب اسمك الكامل',
      name: 'authNameRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `الاسم لازم يكون حرفين على الأقل`
  String get authNameLengthError {
    return Intl.message(
      'الاسم لازم يكون حرفين على الأقل',
      name: 'authNameLengthError',
      desc: '',
      args: [],
    );
  }

  /// `من فضلك اكتب بريدك الإلكتروني`
  String get authEmailRequiredError {
    return Intl.message(
      'من فضلك اكتب بريدك الإلكتروني',
      name: 'authEmailRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `اكتب بريد صحيح، زي name@example.com`
  String get authEmailInvalidError {
    return Intl.message(
      'اكتب بريد صحيح، زي name@example.com',
      name: 'authEmailInvalidError',
      desc: '',
      args: [],
    );
  }

  /// `من فضلك اكتب كلمة المرور`
  String get authPasswordRequiredError {
    return Intl.message(
      'من فضلك اكتب كلمة المرور',
      name: 'authPasswordRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `كلمة المرور لازم تكون 6 أحرف على الأقل`
  String get authPasswordMinLengthError {
    return Intl.message(
      'كلمة المرور لازم تكون 6 أحرف على الأقل',
      name: 'authPasswordMinLengthError',
      desc: '',
      args: [],
    );
  }

  /// `مفيش حساب مسجل بالبريد ده.`
  String get authErrorUserNotFound {
    return Intl.message(
      'مفيش حساب مسجل بالبريد ده.',
      name: 'authErrorUserNotFound',
      desc: '',
      args: [],
    );
  }

  /// `كلمة المرور غير صحيحة، حاول تاني.`
  String get authErrorWrongPassword {
    return Intl.message(
      'كلمة المرور غير صحيحة، حاول تاني.',
      name: 'authErrorWrongPassword',
      desc: '',
      args: [],
    );
  }

  /// `البريد الإلكتروني أو كلمة المرور غير صحيحة.`
  String get authErrorInvalidCredential {
    return Intl.message(
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.',
      name: 'authErrorInvalidCredential',
      desc: '',
      args: [],
    );
  }

  /// `صيغة البريد الإلكتروني غير صحيحة.`
  String get authErrorInvalidEmail {
    return Intl.message(
      'صيغة البريد الإلكتروني غير صحيحة.',
      name: 'authErrorInvalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `البريد الإلكتروني ده مستخدم بالفعل.`
  String get authErrorEmailInUse {
    return Intl.message(
      'البريد الإلكتروني ده مستخدم بالفعل.',
      name: 'authErrorEmailInUse',
      desc: '',
      args: [],
    );
  }

  /// `كلمة المرور ضعيفة، استخدم كلمة أقوى (6 أحرف على الأقل).`
  String get authErrorWeakPassword {
    return Intl.message(
      'كلمة المرور ضعيفة، استخدم كلمة أقوى (6 أحرف على الأقل).',
      name: 'authErrorWeakPassword',
      desc: '',
      args: [],
    );
  }

  /// `تم تعطيل هذا الحساب. تواصل مع الدعم.`
  String get authErrorUserDisabled {
    return Intl.message(
      'تم تعطيل هذا الحساب. تواصل مع الدعم.',
      name: 'authErrorUserDisabled',
      desc: '',
      args: [],
    );
  }

  /// `محاولات كتيرة في وقت قصير، استنى شوية وحاول تاني.`
  String get authErrorTooManyRequests {
    return Intl.message(
      'محاولات كتيرة في وقت قصير، استنى شوية وحاول تاني.',
      name: 'authErrorTooManyRequests',
      desc: '',
      args: [],
    );
  }

  /// `مفيش اتصال بالإنترنت، تأكد من الشبكة وحاول تاني.`
  String get authErrorNetwork {
    return Intl.message(
      'مفيش اتصال بالإنترنت، تأكد من الشبكة وحاول تاني.',
      name: 'authErrorNetwork',
      desc: '',
      args: [],
    );
  }

  /// `خدمة المصادقة في Firebase غير مهيأة أو غير مفعّلة بعد لهذا المشروع.`
  String get authErrorNotConfigured {
    return Intl.message(
      'خدمة المصادقة في Firebase غير مهيأة أو غير مفعّلة بعد لهذا المشروع.',
      name: 'authErrorNotConfigured',
      desc: '',
      args: [],
    );
  }

  /// `التسجيل بالبريد الإلكتروني وكلمة المرور غير مفعّل حالياً في إعدادات Firebase.`
  String get authErrorOperationNotAllowed {
    return Intl.message(
      'التسجيل بالبريد الإلكتروني وكلمة المرور غير مفعّل حالياً في إعدادات Firebase.',
      name: 'authErrorOperationNotAllowed',
      desc: '',
      args: [],
    );
  }

  /// `حصل خطأ غير متوقع، حاول مرة تانية.`
  String get authErrorUnknown {
    return Intl.message(
      'حصل خطأ غير متوقع، حاول مرة تانية.',
      name: 'authErrorUnknown',
      desc: '',
      args: [],
    );
  }

  /// `أهلاً بيك يا {name}! تم تسجيل الدخول بنجاح.`
  String authLoginSuccessMessage(String name) {
    return Intl.message(
      'أهلاً بيك يا $name! تم تسجيل الدخول بنجاح.',
      name: 'authLoginSuccessMessage',
      desc: '',
      args: [name],
    );
  }

  /// `تم تسجيل الدخول بنجاح!`
  String get authLoginSuccessFallback {
    return Intl.message(
      'تم تسجيل الدخول بنجاح!',
      name: 'authLoginSuccessFallback',
      desc: '',
      args: [],
    );
  }

  /// `تم إنشاء حسابك بنجاح!`
  String get authRegisterSuccessMessage {
    return Intl.message(
      'تم إنشاء حسابك بنجاح!',
      name: 'authRegisterSuccessMessage',
      desc: '',
      args: [],
    );
  }

  /// `تم تسجيل الخروج بنجاح.`
  String get authSignedOutMessage {
    return Intl.message(
      'تم تسجيل الخروج بنجاح.',
      name: 'authSignedOutMessage',
      desc: '',
      args: [],
    );
  }

  /// `الرئيسية`
  String get shellTabHome {
    return Intl.message('الرئيسية', name: 'shellTabHome', desc: '', args: []);
  }

  /// `نيفو`
  String get shellTabNevo {
    return Intl.message('نيفو', name: 'shellTabNevo', desc: '', args: []);
  }

  /// `رحلتي`
  String get shellTabGrowth {
    return Intl.message('رحلتي', name: 'shellTabGrowth', desc: '', args: []);
  }

  /// `المخطط`
  String get shellTabPlanner {
    return Intl.message('المخطط', name: 'shellTabPlanner', desc: '', args: []);
  }

  /// `مكتبتي`
  String get shellTabLibrary {
    return Intl.message('مكتبتي', name: 'shellTabLibrary', desc: '', args: []);
  }

  /// `إعادة ضبط التجربة`
  String get shellResetDemoTooltip {
    return Intl.message(
      'إعادة ضبط التجربة',
      name: 'shellResetDemoTooltip',
      desc: '',
      args: [],
    );
  }

  /// `تسجيل الخروج`
  String get shellLogoutTooltip {
    return Intl.message(
      'تسجيل الخروج',
      name: 'shellLogoutTooltip',
      desc: '',
      args: [],
    );
  }

  /// `إعادة ضبط التجربة؟`
  String get shellResetDemoTitle {
    return Intl.message(
      'إعادة ضبط التجربة؟',
      name: 'shellResetDemoTitle',
      desc: '',
      args: [],
    );
  }

  /// `هيتم رجوع كل بيانات التجربة في الرئيسية للوضع الافتراضي.`
  String get shellResetDemoDescription {
    return Intl.message(
      'هيتم رجوع كل بيانات التجربة في الرئيسية للوضع الافتراضي.',
      name: 'shellResetDemoDescription',
      desc: '',
      args: [],
    );
  }

  /// `إعادة ضبط`
  String get shellResetDemoConfirm {
    return Intl.message(
      'إعادة ضبط',
      name: 'shellResetDemoConfirm',
      desc: '',
      args: [],
    );
  }

  /// `تسجيل الخروج؟`
  String get shellLogoutTitle {
    return Intl.message(
      'تسجيل الخروج؟',
      name: 'shellLogoutTitle',
      desc: '',
      args: [],
    );
  }

  /// `متأكد إنك عايز تسجّل خروجك من حسابك؟`
  String get shellLogoutDescription {
    return Intl.message(
      'متأكد إنك عايز تسجّل خروجك من حسابك؟',
      name: 'shellLogoutDescription',
      desc: '',
      args: [],
    );
  }

  /// `خروج`
  String get shellLogoutConfirm {
    return Intl.message('خروج', name: 'shellLogoutConfirm', desc: '', args: []);
  }

  /// `إلغاء`
  String get shellCancel {
    return Intl.message('إلغاء', name: 'shellCancel', desc: '', args: []);
  }

  /// `تمت إعادة ضبط بيانات التجربة.`
  String get shellDemoResetDone {
    return Intl.message(
      'تمت إعادة ضبط بيانات التجربة.',
      name: 'shellDemoResetDone',
      desc: '',
      args: [],
    );
  }

  /// `قريبًا في نيفو`
  String get shellTabComingSoon {
    return Intl.message(
      'قريبًا في نيفو',
      name: 'shellTabComingSoon',
      desc: '',
      args: [],
    );
  }

  /// `شاشة {tab} قيد التجهيز حاليًا.`
  String shellTabComingSoonSubtitle(String tab) {
    return Intl.message(
      'شاشة $tab قيد التجهيز حاليًا.',
      name: 'shellTabComingSoonSubtitle',
      desc: '',
      args: [tab],
    );
  }

  /// `أهلاً، {name}`
  String homeGreeting(String name) {
    return Intl.message(
      'أهلاً، $name',
      name: 'homeGreeting',
      desc: '',
      args: [name],
    );
  }

  /// `أحمد`
  String get homeDefaultUserName {
    return Intl.message(
      'أحمد',
      name: 'homeDefaultUserName',
      desc: '',
      args: [],
    );
  }

  /// `{days} أيام مذاكرة ورا بعض`
  String homeStreakLabel(int days) {
    return Intl.message(
      '$days أيام مذاكرة ورا بعض',
      name: 'homeStreakLabel',
      desc: '',
      args: [days],
    );
  }

  /// `صباح الخير! قولي مزاجك وطاقتك عاملين إيه النهارده؟`
  String get homeMoodBubbleDefault {
    return Intl.message(
      'صباح الخير! قولي مزاجك وطاقتك عاملين إيه النهارده؟',
      name: 'homeMoodBubbleDefault',
      desc: '',
      args: [],
    );
  }

  /// `تمام، سجلتها. هنمشي على قد حالك.`
  String get homeMoodBubbleLogged {
    return Intl.message(
      'تمام، سجلتها. هنمشي على قد حالك.',
      name: 'homeMoodBubbleLogged',
      desc: '',
      args: [],
    );
  }

  /// `واضح إنه يوم تقيل شوية. خدها خطوة خطوة ومفيش ضغط.`
  String get homeMoodBubbleHeavyDay {
    return Intl.message(
      'واضح إنه يوم تقيل شوية. خدها خطوة خطوة ومفيش ضغط.',
      name: 'homeMoodBubbleHeavyDay',
      desc: '',
      args: [],
    );
  }

  /// `المزاج`
  String get homeMoodLabel {
    return Intl.message('المزاج', name: 'homeMoodLabel', desc: '', args: []);
  }

  /// `1 وحش — 5 كويس`
  String get homeMoodLegend {
    return Intl.message(
      '1 وحش — 5 كويس',
      name: 'homeMoodLegend',
      desc: '',
      args: [],
    );
  }

  /// `الطاقة`
  String get homeEnergyLabel {
    return Intl.message('الطاقة', name: 'homeEnergyLabel', desc: '', args: []);
  }

  /// `1 فاضي — 5 مليان`
  String get homeEnergyLegend {
    return Intl.message(
      '1 فاضي — 5 مليان',
      name: 'homeEnergyLegend',
      desc: '',
      args: [],
    );
  }

  /// `زوّد: الحِمل الذهني (اختياري)`
  String get homeMentalLoadToggle {
    return Intl.message(
      'زوّد: الحِمل الذهني (اختياري)',
      name: 'homeMentalLoadToggle',
      desc: '',
      args: [],
    );
  }

  /// `الحِمل الذهني`
  String get homeMentalLoadLabel {
    return Intl.message(
      'الحِمل الذهني',
      name: 'homeMentalLoadLabel',
      desc: '',
      args: [],
    );
  }

  /// `1 خفيف — 5 زحمة جدًا`
  String get homeMentalLoadLegend {
    return Intl.message(
      '1 خفيف — 5 زحمة جدًا',
      name: 'homeMentalLoadLegend',
      desc: '',
      args: [],
    );
  }

  /// `اللي قدامك النهارده`
  String get homeTodayOverviewTitle {
    return Intl.message(
      'اللي قدامك النهارده',
      name: 'homeTodayOverviewTitle',
      desc: '',
      args: [],
    );
  }

  /// `المخطط`
  String get homePlannerButton {
    return Intl.message(
      'المخطط',
      name: 'homePlannerButton',
      desc: '',
      args: [],
    );
  }

  /// `التعلّم والمعرفة`
  String get homePriorityLearning {
    return Intl.message(
      'التعلّم والمعرفة',
      name: 'homePriorityLearning',
      desc: '',
      args: [],
    );
  }

  /// `الصحة النفسية`
  String get homePriorityMentalHealth {
    return Intl.message(
      'الصحة النفسية',
      name: 'homePriorityMentalHealth',
      desc: '',
      args: [],
    );
  }

  /// `و{count} كمان في المخطط. مش لازم كلهم.`
  String homeMoreTasksNote(int count) {
    return Intl.message(
      'و$count كمان في المخطط. مش لازم كلهم.',
      name: 'homeMoreTasksNote',
      desc: '',
      args: [count],
    );
  }

  /// `مفيش حاجة مخططة. ومحدش بيتحاسب على يوم هادي.`
  String get homeNoTasksCalm {
    return Intl.message(
      'مفيش حاجة مخططة. ومحدش بيتحاسب على يوم هادي.',
      name: 'homeNoTasksCalm',
      desc: '',
      args: [],
    );
  }

  /// `خلصت {count} جلسات تركيز النهارده`
  String homeCompletedSessionsToday(int count) {
    return Intl.message(
      'خلصت $count جلسات تركيز النهارده',
      name: 'homeCompletedSessionsToday',
      desc: '',
      args: [count],
    );
  }

  /// `أقرب موعد: {title} (باقي {days} يوم)`
  String homeNearestDeadline(String title, int days) {
    return Intl.message(
      'أقرب موعد: $title (باقي $days يوم)',
      name: 'homeNearestDeadline',
      desc: '',
      args: [title, days],
    );
  }

  /// `ابدأ جلسة تركيز`
  String get homeStartFocusButton {
    return Intl.message(
      'ابدأ جلسة تركيز',
      name: 'homeStartFocusButton',
      desc: '',
      args: [],
    );
  }

  /// `قول لنيفو`
  String get homeTalkToNevoButton {
    return Intl.message(
      'قول لنيفو',
      name: 'homeTalkToNevoButton',
      desc: '',
      args: [],
    );
  }

  /// `ترشيح واحد ليك`
  String get homeFeaturedRecHeader {
    return Intl.message(
      'ترشيح واحد ليك',
      name: 'homeFeaturedRecHeader',
      desc: '',
      args: [],
    );
  }

  /// `Demo`
  String get homeDemoChip {
    return Intl.message('Demo', name: 'homeDemoChip', desc: '', args: []);
  }

  /// `ليه:`
  String get homeRecWhyPrefix {
    return Intl.message('ليه:', name: 'homeRecWhyPrefix', desc: '', args: []);
  }

  /// `من جلساتك:`
  String get homeRecEvidencePrefix {
    return Intl.message(
      'من جلساتك:',
      name: 'homeRecEvidencePrefix',
      desc: '',
      args: [],
    );
  }

  /// `هتستفيد:`
  String get homeRecBenefitPrefix {
    return Intl.message(
      'هتستفيد:',
      name: 'homeRecBenefitPrefix',
      desc: '',
      args: [],
    );
  }

  /// `إزاي:`
  String get homeRecHowPrefix {
    return Intl.message('إزاي:', name: 'homeRecHowPrefix', desc: '', args: []);
  }

  /// `احفظ في المكتبة`
  String get homeRecSaveLibrary {
    return Intl.message(
      'احفظ في المكتبة',
      name: 'homeRecSaveLibrary',
      desc: '',
      args: [],
    );
  }

  /// `مفيد`
  String get homeRecHelpful {
    return Intl.message('مفيد', name: 'homeRecHelpful', desc: '', args: []);
  }

  /// `مش مناسب`
  String get homeRecNotSuitable {
    return Intl.message(
      'مش مناسب',
      name: 'homeRecNotSuitable',
      desc: '',
      args: [],
    );
  }

  /// `مجالاتي`
  String get homeRecMyAreas {
    return Intl.message('مجالاتي', name: 'homeRecMyAreas', desc: '', args: []);
  }

  /// `تم حفظ الترشيح في مكتبتك.`
  String get homeRecSavedFeedback {
    return Intl.message(
      'تم حفظ الترشيح في مكتبتك.',
      name: 'homeRecSavedFeedback',
      desc: '',
      args: [],
    );
  }

  /// `شكرًا! هنفتكر إن الترشيح ده نفعك.`
  String get homeRecHelpfulFeedback {
    return Intl.message(
      'شكرًا! هنفتكر إن الترشيح ده نفعك.',
      name: 'homeRecHelpfulFeedback',
      desc: '',
      args: [],
    );
  }

  /// `تمام، جبنالك ترشيح تاني أنسب.`
  String get homeRecSkippedFeedback {
    return Intl.message(
      'تمام، جبنالك ترشيح تاني أنسب.',
      name: 'homeRecSkippedFeedback',
      desc: '',
      args: [],
    );
  }

  /// `{minutes} د`
  String homeDurationMinutes(int minutes) {
    return Intl.message(
      '$minutes د',
      name: 'homeDurationMinutes',
      desc: '',
      args: [minutes],
    );
  }

  /// `المذاكرة والإنتاجية`
  String get homeStudySectionTitle {
    return Intl.message(
      'المذاكرة والإنتاجية',
      name: 'homeStudySectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `عرض`
  String get homeShowButton {
    return Intl.message('عرض', name: 'homeShowButton', desc: '', args: []);
  }

  /// `إخفاء`
  String get homeHideButton {
    return Intl.message('إخفاء', name: 'homeHideButton', desc: '', args: []);
  }

  /// `تقدير الإنتاجية والإحصائيات والتحليلات. مش لازم دلوقتي.`
  String get homeStudyCollapsedSubtitle {
    return Intl.message(
      'تقدير الإنتاجية والإحصائيات والتحليلات. مش لازم دلوقتي.',
      name: 'homeStudyCollapsedSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `تقدير إنتاجية اليوم`
  String get homeProductivityHeroTitle {
    return Intl.message(
      'تقدير إنتاجية اليوم',
      name: 'homeProductivityHeroTitle',
      desc: '',
      args: [],
    );
  }

  /// `Experimental`
  String get homeExperimentalChip {
    return Intl.message(
      'Experimental',
      name: 'homeExperimentalChip',
      desc: '',
      args: [],
    );
  }

  /// `إنتاجية عالية`
  String get homeProductivityHigh {
    return Intl.message(
      'إنتاجية عالية',
      name: 'homeProductivityHigh',
      desc: '',
      args: [],
    );
  }

  /// `إنتاجية متوسطة`
  String get homeProductivityMedium {
    return Intl.message(
      'إنتاجية متوسطة',
      name: 'homeProductivityMedium',
      desc: '',
      args: [],
    );
  }

  /// `إنتاجية منخفضة`
  String get homeProductivityLow {
    return Intl.message(
      'إنتاجية منخفضة',
      name: 'homeProductivityLow',
      desc: '',
      args: [],
    );
  }

  /// `نوم {hours}h`
  String homeMetricSleep(String hours) {
    return Intl.message(
      'نوم ${hours}h',
      name: 'homeMetricSleep',
      desc: '',
      args: [hours],
    );
  }

  /// `مذاكرة مخططة {hours}h`
  String homeMetricStudy(String hours) {
    return Intl.message(
      'مذاكرة مخططة ${hours}h',
      name: 'homeMetricStudy',
      desc: '',
      args: [hours],
    );
  }

  /// `موبايل أمس {hours}h`
  String homeMetricPhone(String hours) {
    return Intl.message(
      'موبايل أمس ${hours}h',
      name: 'homeMetricPhone',
      desc: '',
      args: [hours],
    );
  }

  /// `توتر {level}/5`
  String homeMetricStress(int level) {
    return Intl.message(
      'توتر $level/5',
      name: 'homeMetricStress',
      desc: '',
      args: [level],
    );
  }

  /// `التقدير ده تجريبي وبيعتمد على Check-in اليومي ومقارنة جلساتك.`
  String get homeProductivityDisclaimer {
    return Intl.message(
      'التقدير ده تجريبي وبيعتمد على Check-in اليومي ومقارنة جلساتك.',
      name: 'homeProductivityDisclaimer',
      desc: '',
      args: [],
    );
  }

  /// `عدّل الـ check-in`
  String get homeEditCheckInButton {
    return Intl.message(
      'عدّل الـ check-in',
      name: 'homeEditCheckInButton',
      desc: '',
      args: [],
    );
  }

  /// `جاوب على ٤ أسئلة سريعة عن نومك وتوترك وخطتك النهارده عشان نطلعلك تقدير تجريبي.`
  String get homeCheckInEmptyDescription {
    return Intl.message(
      'جاوب على ٤ أسئلة سريعة عن نومك وتوترك وخطتك النهارده عشان نطلعلك تقدير تجريبي.',
      name: 'homeCheckInEmptyDescription',
      desc: '',
      args: [],
    );
  }

  /// `ابدأ الـ check-in اليومي`
  String get homeStartCheckInButton {
    return Intl.message(
      'ابدأ الـ check-in اليومي',
      name: 'homeStartCheckInButton',
      desc: '',
      args: [],
    );
  }

  /// `جاهز تذاكر؟`
  String get homeReadyToStudyTitle {
    return Intl.message(
      'جاهز تذاكر؟',
      name: 'homeReadyToStudyTitle',
      desc: '',
      args: [],
    );
  }

  /// `مفيش تشتيت أثناء الجلسة — نيفو هيستناك بعد ما تخلص.`
  String get homeReadyToStudySubtitle {
    return Intl.message(
      'مفيش تشتيت أثناء الجلسة — نيفو هيستناك بعد ما تخلص.',
      name: 'homeReadyToStudySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `اختار مادة أو مهمة، وأنا هحسبلك الوقت والتركيز.`
  String get homeReadyToStudyBubble {
    return Intl.message(
      'اختار مادة أو مهمة، وأنا هحسبلك الوقت والتركيز.',
      name: 'homeReadyToStudyBubble',
      desc: '',
      args: [],
    );
  }

  /// `ابدأ جلسة جديدة`
  String get homeStartNewSessionButton {
    return Intl.message(
      'ابدأ جلسة جديدة',
      name: 'homeStartNewSessionButton',
      desc: '',
      args: [],
    );
  }

  /// `مقترح لك النهارده`
  String get homeTodayRecsTitle {
    return Intl.message(
      'مقترح لك النهارده',
      name: 'homeTodayRecsTitle',
      desc: '',
      args: [],
    );
  }

  /// `جديد`
  String get homeNewChip {
    return Intl.message('جديد', name: 'homeNewChip', desc: '', args: []);
  }

  /// `خطوات صغيرة مبنية على حالتك وجلساتك الأخيرة.`
  String get homeTodayRecsSubtitle {
    return Intl.message(
      'خطوات صغيرة مبنية على حالتك وجلساتك الأخيرة.',
      name: 'homeTodayRecsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `كل الترشيحات`
  String get homeAllRecsButton {
    return Intl.message(
      'كل الترشيحات',
      name: 'homeAllRecsButton',
      desc: '',
      args: [],
    );
  }

  /// `جلسات الأسبوع`
  String get homeWeeklySessionsLabel {
    return Intl.message(
      'جلسات الأسبوع',
      name: 'homeWeeklySessionsLabel',
      desc: '',
      args: [],
    );
  }

  /// `وقت المذاكرة`
  String get homeStudyTimeLabel {
    return Intl.message(
      'وقت المذاكرة',
      name: 'homeStudyTimeLabel',
      desc: '',
      args: [],
    );
  }

  /// `أهداف اتحققت`
  String get homeGoalsAchievedLabel {
    return Intl.message(
      'أهداف اتحققت',
      name: 'homeGoalsAchievedLabel',
      desc: '',
      args: [],
    );
  }

  /// `{done} من {total}`
  String homeGoalsRatio(int done, int total) {
    return Intl.message(
      '$done من $total',
      name: 'homeGoalsRatio',
      desc: '',
      args: [done, total],
    );
  }

  /// `متوسط التركيز`
  String get homeAvgFocusLabel {
    return Intl.message(
      'متوسط التركيز',
      name: 'homeAvgFocusLabel',
      desc: '',
      args: [],
    );
  }

  /// `{avg} / 5`
  String homeFocusRatio(String avg) {
    return Intl.message(
      '$avg / 5',
      name: 'homeFocusRatio',
      desc: '',
      args: [avg],
    );
  }

  /// `{hours}س {minutes}د`
  String homeHoursMinutes(int hours, int minutes) {
    return Intl.message(
      '$hoursس $minutesد',
      name: 'homeHoursMinutes',
      desc: '',
      args: [hours, minutes],
    );
  }

  /// `مذاكرتك آخر 7 أيام`
  String get homeWeeklyChartTitle {
    return Intl.message(
      'مذاكرتك آخر 7 أيام',
      name: 'homeWeeklyChartTitle',
      desc: '',
      args: [],
    );
  }

  /// `بالدقايق`
  String get homeWeeklyChartSubtitle {
    return Intl.message(
      'بالدقايق',
      name: 'homeWeeklyChartSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `أنماط التركيز الشخصية`
  String get homeAnalyticsTitle {
    return Intl.message(
      'أنماط التركيز الشخصية',
      name: 'homeAnalyticsTitle',
      desc: '',
      args: [],
    );
  }

  /// `شوف تحليلك الكامل`
  String get homeAnalyticsViewFullButton {
    return Intl.message(
      'شوف تحليلك الكامل',
      name: 'homeAnalyticsViewFullButton',
      desc: '',
      args: [],
    );
  }

  /// `كمل {remaining} جلسات كمان عشان تفتح أنماط تركيزك ({current} من {target}).`
  String homeAnalyticsLockedText(int remaining, int current, int target) {
    return Intl.message(
      'كمل $remaining جلسات كمان عشان تفتح أنماط تركيزك ($current من $target).',
      name: 'homeAnalyticsLockedText',
      desc: '',
      args: [remaining, current, target],
    );
  }

  /// `شوف التفاصيل`
  String get homeAnalyticsViewDetailsButton {
    return Intl.message(
      'شوف التفاصيل',
      name: 'homeAnalyticsViewDetailsButton',
      desc: '',
      args: [],
    );
  }

  /// `آخر الجلسات`
  String get homeRecentSessionsTitle {
    return Intl.message(
      'آخر الجلسات',
      name: 'homeRecentSessionsTitle',
      desc: '',
      args: [],
    );
  }

  /// `كل السجل`
  String get homeAllHistoryButton {
    return Intl.message(
      'كل السجل',
      name: 'homeAllHistoryButton',
      desc: '',
      args: [],
    );
  }

  /// `التفاصيل`
  String get homeSessionDetailsButton {
    return Intl.message(
      'التفاصيل',
      name: 'homeSessionDetailsButton',
      desc: '',
      args: [],
    );
  }

  /// `Mock`
  String get homeSessionMockChip {
    return Intl.message(
      'Mock',
      name: 'homeSessionMockChip',
      desc: '',
      args: [],
    );
  }

  /// `لسه مسجلتش جلسات النهارده. أول جلسة هتفتح السجل!`
  String get homeSessionEmptyBubble {
    return Intl.message(
      'لسه مسجلتش جلسات النهارده. أول جلسة هتفتح السجل!',
      name: 'homeSessionEmptyBubble',
      desc: '',
      args: [],
    );
  }

  /// `الجلسات المعلمة بـ Mock هي بيانات تجريبية للمعاينة.`
  String get homeSessionDisclaimer {
    return Intl.message(
      'الجلسات المعلمة بـ Mock هي بيانات تجريبية للمعاينة.',
      name: 'homeSessionDisclaimer',
      desc: '',
      args: [],
    );
  }

  /// `Check-in اليومي`
  String get checkInTitle {
    return Intl.message(
      'Check-in اليومي',
      name: 'checkInTitle',
      desc: '',
      args: [],
    );
  }

  /// `مرة في اليوم. تقدر تعدّله بعدين والتقدير بيتحدّث.`
  String get checkInSubtitle {
    return Intl.message(
      'مرة في اليوم. تقدر تعدّله بعدين والتقدير بيتحدّث.',
      name: 'checkInSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `كل رقم هنا بيساعدني أفهم يومك أحسن.`
  String get checkInBubbleDefault {
    return Intl.message(
      'كل رقم هنا بيساعدني أفهم يومك أحسن.',
      name: 'checkInBubbleDefault',
      desc: '',
      args: [],
    );
  }

  /// `نومك قليل النهارده. خلي الجلسات قصيرة وخد بريكات أكتر.`
  String get checkInBubbleLowSleep {
    return Intl.message(
      'نومك قليل النهارده. خلي الجلسات قصيرة وخد بريكات أكتر.',
      name: 'checkInBubbleLowSleep',
      desc: '',
      args: [],
    );
  }

  /// `التوتر عالي شوية — ابدأ بأسهل مهمة عشان تدخل في المود.`
  String get checkInBubbleHighStress {
    return Intl.message(
      'التوتر عالي شوية — ابدأ بأسهل مهمة عشان تدخل في المود.',
      name: 'checkInBubbleHighStress',
      desc: '',
      args: [],
    );
  }

  /// `حالتك هادية ورايقة! وقت ممتاز تخلص فيه حاجة مهمة.`
  String get checkInBubbleLowStress {
    return Intl.message(
      'حالتك هادية ورايقة! وقت ممتاز تخلص فيه حاجة مهمة.',
      name: 'checkInBubbleLowStress',
      desc: '',
      args: [],
    );
  }

  /// `نمت كام ساعة؟`
  String get checkInSleepQuestion {
    return Intl.message(
      'نمت كام ساعة؟',
      name: 'checkInSleepQuestion',
      desc: '',
      args: [],
    );
  }

  /// `هتذاكر كام ساعة النهارده إجمالًا؟`
  String get checkInStudyQuestion {
    return Intl.message(
      'هتذاكر كام ساعة النهارده إجمالًا؟',
      name: 'checkInStudyQuestion',
      desc: '',
      args: [],
    );
  }

  /// `استخدمت الموبايل كام ساعة امبارح؟`
  String get checkInPhoneQuestion {
    return Intl.message(
      'استخدمت الموبايل كام ساعة امبارح؟',
      name: 'checkInPhoneQuestion',
      desc: '',
      args: [],
    );
  }

  /// `مستوى التوتر دلوقتي (1 هادي — 5 متوتر جدًا)`
  String get checkInStressQuestion {
    return Intl.message(
      'مستوى التوتر دلوقتي (1 هادي — 5 متوتر جدًا)',
      name: 'checkInStressQuestion',
      desc: '',
      args: [],
    );
  }

  /// `{hours} س`
  String checkInHoursUnit(String hours) {
    return Intl.message(
      '$hours س',
      name: 'checkInHoursUnit',
      desc: '',
      args: [hours],
    );
  }

  /// `احسب التقدير التجريبي`
  String get checkInCalculateButton {
    return Intl.message(
      'احسب التقدير التجريبي',
      name: 'checkInCalculateButton',
      desc: '',
      args: [],
    );
  }

  /// `رجوع`
  String get checkInBackButton {
    return Intl.message('رجوع', name: 'checkInBackButton', desc: '', args: []);
  }

  /// `التقدير اتحدّث`
  String get checkInUpdatedSnackbar {
    return Intl.message(
      'التقدير اتحدّث',
      name: 'checkInUpdatedSnackbar',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'en'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
