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

  /// `إعداد الجلسة`
  String get focusSetupTitle {
    return Intl.message(
      'إعداد الجلسة',
      name: 'focusSetupTitle',
      desc: '',
      args: [],
    );
  }

  /// `ظبّط هدفك ومدة التركيز عشان نيفو يظبط الإيقاع معاك.`
  String get focusSetupSubtitle {
    return Intl.message(
      'ظبّط هدفك ومدة التركيز عشان نيفو يظبط الإيقاع معاك.',
      name: 'focusSetupSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `من غير تقدير`
  String get focusEstimateWithout {
    return Intl.message(
      'من غير تقدير',
      name: 'focusEstimateWithout',
      desc: '',
      args: [],
    );
  }

  /// `Experimental {score}/100`
  String focusEstimateChip(int score) {
    return Intl.message(
      'Experimental $score/100',
      name: 'focusEstimateChip',
      desc: '',
      args: [score],
    );
  }

  /// `اختر نوع المهمة والمدة، وأنا هفضل جنبك من غير إزعاج.`
  String get focusSetupBubbleDefault {
    return Intl.message(
      'اختر نوع المهمة والمدة، وأنا هفضل جنبك من غير إزعاج.',
      name: 'focusSetupBubbleDefault',
      desc: '',
      args: [],
    );
  }

  /// `توترك عالي شوية — ٢٥ دقيقة كفاية عشان تبدأ بهدوء.`
  String get focusSetupBubbleHighStress {
    return Intl.message(
      'توترك عالي شوية — ٢٥ دقيقة كفاية عشان تبدأ بهدوء.',
      name: 'focusSetupBubbleHighStress',
      desc: '',
      args: [],
    );
  }

  /// `لو الموبايل جنبك، حاول تقلب الشاشة أو تسيبه بعيد شوية.`
  String get focusSetupBubblePhoneNearby {
    return Intl.message(
      'لو الموبايل جنبك، حاول تقلب الشاشة أو تسيبه بعيد شوية.',
      name: 'focusSetupBubblePhoneNearby',
      desc: '',
      args: [],
    );
  }

  /// `طاقتك ممتازة وموبايلك بعيد! جلسة قوية مستنياك.`
  String get focusSetupBubbleReadyLong {
    return Intl.message(
      'طاقتك ممتازة وموبايلك بعيد! جلسة قوية مستنياك.',
      name: 'focusSetupBubbleReadyLong',
      desc: '',
      args: [],
    );
  }

  /// `هدف واضح: {goal}`
  String focusSetupBubbleWithGoal(String goal) {
    return Intl.message(
      'هدف واضح: $goal',
      name: 'focusSetupBubbleWithGoal',
      desc: '',
      args: [goal],
    );
  }

  /// `الجلسة`
  String get focusConfigSectionTitle {
    return Intl.message(
      'الجلسة',
      name: 'focusConfigSectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `هدف الجلسة (اختياري)`
  String get focusGoalLabel {
    return Intl.message(
      'هدف الجلسة (اختياري)',
      name: 'focusGoalLabel',
      desc: '',
      args: [],
    );
  }

  /// `مثلاً: أحل 10 مسائل`
  String get focusGoalHint {
    return Intl.message(
      'مثلاً: أحل 10 مسائل',
      name: 'focusGoalHint',
      desc: '',
      args: [],
    );
  }

  /// `نوع المهمة`
  String get focusTaskTypeLabel {
    return Intl.message(
      'نوع المهمة',
      name: 'focusTaskTypeLabel',
      desc: '',
      args: [],
    );
  }

  /// `حل مسائل`
  String get focusTaskProblems {
    return Intl.message(
      'حل مسائل',
      name: 'focusTaskProblems',
      desc: '',
      args: [],
    );
  }

  /// `مراجعة`
  String get focusTaskReview {
    return Intl.message('مراجعة', name: 'focusTaskReview', desc: '', args: []);
  }

  /// `تلخيص`
  String get focusTaskSummary {
    return Intl.message('تلخيص', name: 'focusTaskSummary', desc: '', args: []);
  }

  /// `قراءة`
  String get focusTaskReading {
    return Intl.message('قراءة', name: 'focusTaskReading', desc: '', args: []);
  }

  /// `المدة (بالدقايق)`
  String get focusDurationLabel {
    return Intl.message(
      'المدة (بالدقايق)',
      name: 'focusDurationLabel',
      desc: '',
      args: [],
    );
  }

  /// `حالتك دلوقتي`
  String get focusStateSectionTitle {
    return Intl.message(
      'حالتك دلوقتي',
      name: 'focusStateSectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `التوتر`
  String get focusStressLabel {
    return Intl.message('التوتر', name: 'focusStressLabel', desc: '', args: []);
  }

  /// `1 هادي — 5 متوتر جدًا`
  String get focusStressLegend {
    return Intl.message(
      '1 هادي — 5 متوتر جدًا',
      name: 'focusStressLegend',
      desc: '',
      args: [],
    );
  }

  /// `الطاقة`
  String get focusEnergyLabel {
    return Intl.message('الطاقة', name: 'focusEnergyLabel', desc: '', args: []);
  }

  /// `1 فاضي — 5 مليان`
  String get focusEnergyLegend {
    return Intl.message(
      '1 فاضي — 5 مليان',
      name: 'focusEnergyLegend',
      desc: '',
      args: [],
    );
  }

  /// `مكان الموبايل`
  String get focusPhoneLabel {
    return Intl.message(
      'مكان الموبايل',
      name: 'focusPhoneLabel',
      desc: '',
      args: [],
    );
  }

  /// `جنبي`
  String get focusPhoneNearby {
    return Intl.message('جنبي', name: 'focusPhoneNearby', desc: '', args: []);
  }

  /// `بعيد عني`
  String get focusPhoneAway {
    return Intl.message('بعيد عني', name: 'focusPhoneAway', desc: '', args: []);
  }

  /// `الكافيين`
  String get focusCaffeineLabel {
    return Intl.message(
      'الكافيين',
      name: 'focusCaffeineLabel',
      desc: '',
      args: [],
    );
  }

  /// `شربت`
  String get focusCaffeineYes {
    return Intl.message('شربت', name: 'focusCaffeineYes', desc: '', args: []);
  }

  /// `لا`
  String get focusCaffeineNo {
    return Intl.message('لا', name: 'focusCaffeineNo', desc: '', args: []);
  }

  /// `الجوع`
  String get focusHungerLabel {
    return Intl.message('الجوع', name: 'focusHungerLabel', desc: '', args: []);
  }

  /// `جعان`
  String get focusHungerHungry {
    return Intl.message('جعان', name: 'focusHungerHungry', desc: '', args: []);
  }

  /// `شبعان`
  String get focusHungerFull {
    return Intl.message('شبعان', name: 'focusHungerFull', desc: '', args: []);
  }

  /// `قبل ما تبدأ`
  String get focusPreRecTitle {
    return Intl.message(
      'قبل ما تبدأ',
      name: 'focusPreRecTitle',
      desc: '',
      args: [],
    );
  }

  /// `ترشيح`
  String get focusPreRecChip {
    return Intl.message('ترشيح', name: 'focusPreRecChip', desc: '', args: []);
  }

  /// `ابدأ جلسة التركيز`
  String get focusStartButton {
    return Intl.message(
      'ابدأ جلسة التركيز',
      name: 'focusStartButton',
      desc: '',
      args: [],
    );
  }

  /// `رجوع`
  String get focusBackButton {
    return Intl.message('رجوع', name: 'focusBackButton', desc: '', args: []);
  }

  /// `جلسة قيد التنفيذ`
  String get focusInProgressTopBar {
    return Intl.message(
      'جلسة قيد التنفيذ',
      name: 'focusInProgressTopBar',
      desc: '',
      args: [],
    );
  }

  /// `المتبقي`
  String get focusRemainingLabel {
    return Intl.message(
      'المتبقي',
      name: 'focusRemainingLabel',
      desc: '',
      args: [],
    );
  }

  /// `عرض مُسرّع: الثانية = دقيقة`
  String get focusSpeedDemoBadge {
    return Intl.message(
      'عرض مُسرّع: الثانية = دقيقة',
      name: 'focusSpeedDemoBadge',
      desc: '',
      args: [],
    );
  }

  /// `مكملين بهدوء… خطوة بخطوة.`
  String get focusCheer1 {
    return Intl.message(
      'مكملين بهدوء… خطوة بخطوة.',
      name: 'focusCheer1',
      desc: '',
      args: [],
    );
  }

  /// `تركيزك دلوقتي أهم من السرعة.`
  String get focusCheer2 {
    return Intl.message(
      'تركيزك دلوقتي أهم من السرعة.',
      name: 'focusCheer2',
      desc: '',
      args: [],
    );
  }

  /// `سيب الموبايل على جنب واستمر.`
  String get focusCheer3 {
    return Intl.message(
      'سيب الموبايل على جنب واستمر.',
      name: 'focusCheer3',
      desc: '',
      args: [],
    );
  }

  /// `إنت ماشي كويس جدًا، كمل!`
  String get focusCheer4 {
    return Intl.message(
      'إنت ماشي كويس جدًا، كمل!',
      name: 'focusCheer4',
      desc: '',
      args: [],
    );
  }

  /// `دقايق صغيرة بتفرق كتير في الآخر.`
  String get focusCheer5 {
    return Intl.message(
      'دقايق صغيرة بتفرق كتير في الآخر.',
      name: 'focusCheer5',
      desc: '',
      args: [],
    );
  }

  /// `أنا هنا ساكت، بس بشجعك!`
  String get focusCheer6 {
    return Intl.message(
      'أنا هنا ساكت، بس بشجعك!',
      name: 'focusCheer6',
      desc: '',
      args: [],
    );
  }

  /// `خلّصت بدري`
  String get focusFinishEarlyButton {
    return Intl.message(
      'خلّصت بدري',
      name: 'focusFinishEarlyButton',
      desc: '',
      args: [],
    );
  }

  /// `وقّفت الجلسة`
  String get focusAbandonButton {
    return Intl.message(
      'وقّفت الجلسة',
      name: 'focusAbandonButton',
      desc: '',
      args: [],
    );
  }

  /// `تسريع العرض (60x)`
  String get focusSpeedToggleNormal {
    return Intl.message(
      'تسريع العرض (60x)',
      name: 'focusSpeedToggleNormal',
      desc: '',
      args: [],
    );
  }

  /// `السرعة العادية (1x)`
  String get focusSpeedToggleFast {
    return Intl.message(
      'السرعة العادية (1x)',
      name: 'focusSpeedToggleFast',
      desc: '',
      args: [],
    );
  }

  /// `توقّف الجلسة دلوقتي؟`
  String get focusAbandonConfirmTitle {
    return Intl.message(
      'توقّف الجلسة دلوقتي؟',
      name: 'focusAbandonConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `تقدر تسجّل الوقت اللي ذاكرته كجلسة متوقفة أو تمسحها.`
  String get focusAbandonConfirmDesc {
    return Intl.message(
      'تقدر تسجّل الوقت اللي ذاكرته كجلسة متوقفة أو تمسحها.',
      name: 'focusAbandonConfirmDesc',
      desc: '',
      args: [],
    );
  }

  /// `وقّف الجلسة`
  String get focusAbandonConfirmYes {
    return Intl.message(
      'وقّف الجلسة',
      name: 'focusAbandonConfirmYes',
      desc: '',
      args: [],
    );
  }

  /// `وقّفت الجلسة`
  String get focusAbandonTitle {
    return Intl.message(
      'وقّفت الجلسة',
      name: 'focusAbandonTitle',
      desc: '',
      args: [],
    );
  }

  /// `المدة الفعلية: {duration}`
  String focusAbandonDurationLabel(String duration) {
    return Intl.message(
      'المدة الفعلية: $duration',
      name: 'focusAbandonDurationLabel',
      desc: '',
      args: [duration],
    );
  }

  /// `مفيش مشكلة خالص. أحيانًا الوقفة بتكون أذكى قرار.`
  String get focusAbandonBubble {
    return Intl.message(
      'مفيش مشكلة خالص. أحيانًا الوقفة بتكون أذكى قرار.',
      name: 'focusAbandonBubble',
      desc: '',
      args: [],
    );
  }

  /// `تسجيل الجلسة المتوقفة بيساعد نيفو يفهم إيه اللي بيقطع تركيزك من غير أي لوم.`
  String get focusAbandonNote {
    return Intl.message(
      'تسجيل الجلسة المتوقفة بيساعد نيفو يفهم إيه اللي بيقطع تركيزك من غير أي لوم.',
      name: 'focusAbandonNote',
      desc: '',
      args: [],
    );
  }

  /// `سجّلها كمتوقفة`
  String get focusLogAbandonedButton {
    return Intl.message(
      'سجّلها كمتوقفة',
      name: 'focusLogAbandonedButton',
      desc: '',
      args: [],
    );
  }

  /// `امسحها`
  String get focusDiscardSessionButton {
    return Intl.message(
      'امسحها',
      name: 'focusDiscardSessionButton',
      desc: '',
      args: [],
    );
  }

  /// `خلّصت المدة كلها!`
  String get focusCompletedFullTitle {
    return Intl.message(
      'خلّصت المدة كلها!',
      name: 'focusCompletedFullTitle',
      desc: '',
      args: [],
    );
  }

  /// `الجلسة خلصت`
  String get focusCompletedEarlyTitle {
    return Intl.message(
      'الجلسة خلصت',
      name: 'focusCompletedEarlyTitle',
      desc: '',
      args: [],
    );
  }

  /// `الفعلي: {actual} من {planned}`
  String focusActualVsPlanned(String actual, String planned) {
    return Intl.message(
      'الفعلي: $actual من $planned',
      name: 'focusActualVsPlanned',
      desc: '',
      args: [actual, planned],
    );
  }

  /// `قولّي الجلسة كانت إزاي`
  String get focusReflectionTitle {
    return Intl.message(
      'قولّي الجلسة كانت إزاي',
      name: 'focusReflectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `البريكات`
  String get focusBreaksLabel {
    return Intl.message(
      'البريكات',
      name: 'focusBreaksLabel',
      desc: '',
      args: [],
    );
  }

  /// `٠`
  String get focusBreaks0 {
    return Intl.message('٠', name: 'focusBreaks0', desc: '', args: []);
  }

  /// `١`
  String get focusBreaks1 {
    return Intl.message('١', name: 'focusBreaks1', desc: '', args: []);
  }

  /// `٢`
  String get focusBreaks2 {
    return Intl.message('٢', name: 'focusBreaks2', desc: '', args: []);
  }

  /// `٣+`
  String get focusBreaks3Plus {
    return Intl.message('٣+', name: 'focusBreaks3Plus', desc: '', args: []);
  }

  /// `المشتتات`
  String get focusDistractionsLabel {
    return Intl.message(
      'المشتتات',
      name: 'focusDistractionsLabel',
      desc: '',
      args: [],
    );
  }

  /// `٠`
  String get focusDistractions0 {
    return Intl.message('٠', name: 'focusDistractions0', desc: '', args: []);
  }

  /// `١–٢`
  String get focusDistractions1To2 {
    return Intl.message(
      '١–٢',
      name: 'focusDistractions1To2',
      desc: '',
      args: [],
    );
  }

  /// `٣–٥`
  String get focusDistractions3To5 {
    return Intl.message(
      '٣–٥',
      name: 'focusDistractions3To5',
      desc: '',
      args: [],
    );
  }

  /// `٦+`
  String get focusDistractions6Plus {
    return Intl.message(
      '٦+',
      name: 'focusDistractions6Plus',
      desc: '',
      args: [],
    );
  }

  /// `إنجاز الهدف`
  String get focusGoalOutcomeLabel {
    return Intl.message(
      'إنجاز الهدف',
      name: 'focusGoalOutcomeLabel',
      desc: '',
      args: [],
    );
  }

  /// `خلصت هدفي`
  String get focusOutcomeMet {
    return Intl.message(
      'خلصت هدفي',
      name: 'focusOutcomeMet',
      desc: '',
      args: [],
    );
  }

  /// `خلصت جزء منه`
  String get focusOutcomePartial {
    return Intl.message(
      'خلصت جزء منه',
      name: 'focusOutcomePartial',
      desc: '',
      args: [],
    );
  }

  /// `ماخلصتوش`
  String get focusOutcomeMissed {
    return Intl.message(
      'ماخلصتوش',
      name: 'focusOutcomeMissed',
      desc: '',
      args: [],
    );
  }

  /// `مستوى التركيز`
  String get focusRatingLabel {
    return Intl.message(
      'مستوى التركيز',
      name: 'focusRatingLabel',
      desc: '',
      args: [],
    );
  }

  /// `صعوبة المهمة (اختياري)`
  String get focusDifficultyLabel {
    return Intl.message(
      'صعوبة المهمة (اختياري)',
      name: 'focusDifficultyLabel',
      desc: '',
      args: [],
    );
  }

  /// `حفظ الجلسة`
  String get focusSaveButton {
    return Intl.message(
      'حفظ الجلسة',
      name: 'focusSaveButton',
      desc: '',
      args: [],
    );
  }

  /// `اتحفظت الجلسة`
  String get focusSavedSnackbar {
    return Intl.message(
      'اتحفظت الجلسة',
      name: 'focusSavedSnackbar',
      desc: '',
      args: [],
    );
  }

  /// `ملخص الجلسة`
  String get focusSummaryTitle {
    return Intl.message(
      'ملخص الجلسة',
      name: 'focusSummaryTitle',
      desc: '',
      args: [],
    );
  }

  /// `متوقفة`
  String get focusAbandonedChip {
    return Intl.message(
      'متوقفة',
      name: 'focusAbandonedChip',
      desc: '',
      args: [],
    );
  }

  /// `المدة الفعلية`
  String get focusSummaryDurationStat {
    return Intl.message(
      'المدة الفعلية',
      name: 'focusSummaryDurationStat',
      desc: '',
      args: [],
    );
  }

  /// `البريكات`
  String get focusSummaryBreaksStat {
    return Intl.message(
      'البريكات',
      name: 'focusSummaryBreaksStat',
      desc: '',
      args: [],
    );
  }

  /// `المشتتات`
  String get focusSummaryDistractionsStat {
    return Intl.message(
      'المشتتات',
      name: 'focusSummaryDistractionsStat',
      desc: '',
      args: [],
    );
  }

  /// `التركيز المسجّل`
  String get focusSummaryFocusStat {
    return Intl.message(
      'التركيز المسجّل',
      name: 'focusSummaryFocusStat',
      desc: '',
      args: [],
    );
  }

  /// `أداءك الفعلي كان أقوى من التقدير! استمر على نفس الإيقاع.`
  String get focusComparisonHigh {
    return Intl.message(
      'أداءك الفعلي كان أقوى من التقدير! استمر على نفس الإيقاع.',
      name: 'focusComparisonHigh',
      desc: '',
      args: [],
    );
  }

  /// `النتيجة ماشية مع تقدير اليوم بشكل قريب جدًا.`
  String get focusComparisonMatched {
    return Intl.message(
      'النتيجة ماشية مع تقدير اليوم بشكل قريب جدًا.',
      name: 'focusComparisonMatched',
      desc: '',
      args: [],
    );
  }

  /// `التشتت أو التعب أثّروا شوية — جرّب جلسة أقصر المرة الجاية.`
  String get focusComparisonLow {
    return Intl.message(
      'التشتت أو التعب أثّروا شوية — جرّب جلسة أقصر المرة الجاية.',
      name: 'focusComparisonLow',
      desc: '',
      args: [],
    );
  }

  /// `قبل الجلسة — تقدير اليوم`
  String get focusBeforeCardTitle {
    return Intl.message(
      'قبل الجلسة — تقدير اليوم',
      name: 'focusBeforeCardTitle',
      desc: '',
      args: [],
    );
  }

  /// `مفيش check-in اتسجل النهارده للمقارنة.`
  String get focusBeforeEmptyNote {
    return Intl.message(
      'مفيش check-in اتسجل النهارده للمقارنة.',
      name: 'focusBeforeEmptyNote',
      desc: '',
      args: [],
    );
  }

  /// `بعد الجلسة — تركيزك وإنجاز هدفك`
  String get focusAfterCardTitle {
    return Intl.message(
      'بعد الجلسة — تركيزك وإنجاز هدفك',
      name: 'focusAfterCardTitle',
      desc: '',
      args: [],
    );
  }

  /// `الجلسة اتسجلت كمتوقفة ومش بتتحسب في تقييم الأهداف.`
  String get focusAfterAbandonedNote {
    return Intl.message(
      'الجلسة اتسجلت كمتوقفة ومش بتتحسب في تقييم الأهداف.',
      name: 'focusAfterAbandonedNote',
      desc: '',
      args: [],
    );
  }

  /// `حالتك وقت الجلسة`
  String get focusConditionsTitle {
    return Intl.message(
      'حالتك وقت الجلسة',
      name: 'focusConditionsTitle',
      desc: '',
      args: [],
    );
  }

  /// `الخطوة الجاية`
  String get focusNextStepTitle {
    return Intl.message(
      'الخطوة الجاية',
      name: 'focusNextStepTitle',
      desc: '',
      args: [],
    );
  }

  /// `الرئيسية`
  String get focusHomeAction {
    return Intl.message(
      'الرئيسية',
      name: 'focusHomeAction',
      desc: '',
      args: [],
    );
  }

  /// `جلسة جديدة`
  String get focusNewSessionAction {
    return Intl.message(
      'جلسة جديدة',
      name: 'focusNewSessionAction',
      desc: '',
      args: [],
    );
  }

  /// `السجل`
  String get focusHistoryAction {
    return Intl.message(
      'السجل',
      name: 'focusHistoryAction',
      desc: '',
      args: [],
    );
  }

  /// `سجل الجلسات`
  String get focusHistoryTitle {
    return Intl.message(
      'سجل الجلسات',
      name: 'focusHistoryTitle',
      desc: '',
      args: [],
    );
  }

  /// `لسه مفيش جلسات مسجلة. ابدأ أول جلسة تركيز دلوقتي!`
  String get focusHistoryEmpty {
    return Intl.message(
      'لسه مفيش جلسات مسجلة. ابدأ أول جلسة تركيز دلوقتي!',
      name: 'focusHistoryEmpty',
      desc: '',
      args: [],
    );
  }

  /// `{count} د`
  String focusMinutesShort(int count) {
    return Intl.message(
      '$count د',
      name: 'focusMinutesShort',
      desc: '',
      args: [count],
    );
  }

  /// `{count} ث`
  String focusSecondsShort(int count) {
    return Intl.message(
      '$count ث',
      name: 'focusSecondsShort',
      desc: '',
      args: [count],
    );
  }

  /// `حسابي`
  String get shellTabProfile {
    return Intl.message('حسابي', name: 'shellTabProfile', desc: '', args: []);
  }

  /// `الملف الشخصي والإعدادات`
  String get profileTitle {
    return Intl.message(
      'الملف الشخصي والإعدادات',
      name: 'profileTitle',
      desc: '',
      args: [],
    );
  }

  /// `ahmed.focus@nivo.app`
  String get profileDefaultEmail {
    return Intl.message(
      'ahmed.focus@nivo.app',
      name: 'profileDefaultEmail',
      desc: '',
      args: [],
    );
  }

  /// `تعديل الملف الشخصي`
  String get profileEditButton {
    return Intl.message(
      'تعديل الملف الشخصي',
      name: 'profileEditButton',
      desc: '',
      args: [],
    );
  }

  /// `تعديل الاسم`
  String get profileEditSheetTitle {
    return Intl.message(
      'تعديل الاسم',
      name: 'profileEditSheetTitle',
      desc: '',
      args: [],
    );
  }

  /// `الاسم ده هيظهر في الترحيب اليومي داخل نيفو.`
  String get profileEditSheetSubtitle {
    return Intl.message(
      'الاسم ده هيظهر في الترحيب اليومي داخل نيفو.',
      name: 'profileEditSheetSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `الاسم`
  String get profileEditNameLabel {
    return Intl.message(
      'الاسم',
      name: 'profileEditNameLabel',
      desc: '',
      args: [],
    );
  }

  /// `اكتب اسمك`
  String get profileEditNameHint {
    return Intl.message(
      'اكتب اسمك',
      name: 'profileEditNameHint',
      desc: '',
      args: [],
    );
  }

  /// `حفظ التغييرات`
  String get profileEditSaveButton {
    return Intl.message(
      'حفظ التغييرات',
      name: 'profileEditSaveButton',
      desc: '',
      args: [],
    );
  }

  /// `تم تحديث الاسم بنجاح`
  String get profileEditUpdatedSnackbar {
    return Intl.message(
      'تم تحديث الاسم بنجاح',
      name: 'profileEditUpdatedSnackbar',
      desc: '',
      args: [],
    );
  }

  /// `{count} جلسات`
  String profileStatSessions(int count) {
    return Intl.message(
      '$count جلسات',
      name: 'profileStatSessions',
      desc: '',
      args: [count],
    );
  }

  /// `{days} أيام streak`
  String profileStatStreak(int days) {
    return Intl.message(
      '$days أيام streak',
      name: 'profileStatStreak',
      desc: '',
      args: [days],
    );
  }

  /// `{count} أولويات`
  String profileStatPriorities(int count) {
    return Intl.message(
      '$count أولويات',
      name: 'profileStatPriorities',
      desc: '',
      args: [count],
    );
  }

  /// `المظهر`
  String get profileAppearanceTitle {
    return Intl.message(
      'المظهر',
      name: 'profileAppearanceTitle',
      desc: '',
      args: [],
    );
  }

  /// `اختار الوضع المناسب لتركيزك دلوقتي.`
  String get profileAppearanceSubtitle {
    return Intl.message(
      'اختار الوضع المناسب لتركيزك دلوقتي.',
      name: 'profileAppearanceSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `داكن`
  String get profileThemeDark {
    return Intl.message('داكن', name: 'profileThemeDark', desc: '', args: []);
  }

  /// `فاتح`
  String get profileThemeLight {
    return Intl.message('فاتح', name: 'profileThemeLight', desc: '', args: []);
  }

  /// `اللغة`
  String get profileLanguageTitle {
    return Intl.message(
      'اللغة',
      name: 'profileLanguageTitle',
      desc: '',
      args: [],
    );
  }

  /// `يتغيّر اتجاه الواجهة واللغة فورًا.`
  String get profileLanguageSubtitle {
    return Intl.message(
      'يتغيّر اتجاه الواجهة واللغة فورًا.',
      name: 'profileLanguageSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `العربية (AR)`
  String get profileLangArabic {
    return Intl.message(
      'العربية (AR)',
      name: 'profileLangArabic',
      desc: '',
      args: [],
    );
  }

  /// `English (EN)`
  String get profileLangEnglish {
    return Intl.message(
      'English (EN)',
      name: 'profileLangEnglish',
      desc: '',
      args: [],
    );
  }

  /// `تم تغيير اللغة إلى العربية`
  String get profileLangUpdatedSnackbar {
    return Intl.message(
      'تم تغيير اللغة إلى العربية',
      name: 'profileLangUpdatedSnackbar',
      desc: '',
      args: [],
    );
  }

  /// `تفضيلات التطبيق`
  String get profilePreferencesTitle {
    return Intl.message(
      'تفضيلات التطبيق',
      name: 'profilePreferencesTitle',
      desc: '',
      args: [],
    );
  }

  /// `تقليل الحركات`
  String get profileReduceAnimationsTitle {
    return Intl.message(
      'تقليل الحركات',
      name: 'profileReduceAnimationsTitle',
      desc: '',
      args: [],
    );
  }

  /// `تقليل الانتقالات والاهتزازات البصرية.`
  String get profileReduceAnimationsSubtitle {
    return Intl.message(
      'تقليل الانتقالات والاهتزازات البصرية.',
      name: 'profileReduceAnimationsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `تذكير الـ Check-in اليومي`
  String get profileDailyReminderTitle {
    return Intl.message(
      'تذكير الـ Check-in اليومي',
      name: 'profileDailyReminderTitle',
      desc: '',
      args: [],
    );
  }

  /// `تذكير خفيف كل صباح قبل المذاكرة.`
  String get profileDailyReminderSubtitle {
    return Intl.message(
      'تذكير خفيف كل صباح قبل المذاكرة.',
      name: 'profileDailyReminderSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `أولوياتي ومجالاتي`
  String get profilePrioritiesRowTitle {
    return Intl.message(
      'أولوياتي ومجالاتي',
      name: 'profilePrioritiesRowTitle',
      desc: '',
      args: [],
    );
  }

  /// `إدارة مجالات التركيز والنمو الشخصي.`
  String get profilePrioritiesRowSubtitle {
    return Intl.message(
      'إدارة مجالات التركيز والنمو الشخصي.',
      name: 'profilePrioritiesRowSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `الحساب والبيانات`
  String get profileAccountTitle {
    return Intl.message(
      'الحساب والبيانات',
      name: 'profileAccountTitle',
      desc: '',
      args: [],
    );
  }

  /// `إعادة ضبط بيانات العرض`
  String get profileResetDemoTitle {
    return Intl.message(
      'إعادة ضبط بيانات العرض',
      name: 'profileResetDemoTitle',
      desc: '',
      args: [],
    );
  }

  /// `رجوع حالة التجربة للوضع الافتراضي.`
  String get profileResetDemoSubtitle {
    return Intl.message(
      'رجوع حالة التجربة للوضع الافتراضي.',
      name: 'profileResetDemoSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `تسجيل الخروج`
  String get profileLogoutButton {
    return Intl.message(
      'تسجيل الخروج',
      name: 'profileLogoutButton',
      desc: '',
      args: [],
    );
  }

  /// `NVIO v1.0.0`
  String get profileAppVersion {
    return Intl.message(
      'NVIO v1.0.0',
      name: 'profileAppVersion',
      desc: '',
      args: [],
    );
  }

  /// `نيفو`
  String get nevoTitle {
    return Intl.message('نيفو', name: 'nevoTitle', desc: '', args: []);
  }

  /// `محاكاة بقواعد، مش AI`
  String get nevoRuleBadge {
    return Intl.message(
      'محاكاة بقواعد، مش AI',
      name: 'nevoRuleBadge',
      desc: '',
      args: [],
    );
  }

  /// `اكتب براحتك، وأنا بسمعك الأول.`
  String get nevoSubtitle {
    return Intl.message(
      'اكتب براحتك، وأنا بسمعك الأول.',
      name: 'nevoSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `أولوياتك: {priorities}.`
  String nevoActivePrioritiesPrefix(String priorities) {
    return Intl.message(
      'أولوياتك: $priorities.',
      name: 'nevoActivePrioritiesPrefix',
      desc: '',
      args: [priorities],
    );
  }

  /// `أنا هنا. تحب تحكي، نفهم حاجة سوا، ولا نرتّب يومك؟`
  String get nevoWelcomeMessage {
    return Intl.message(
      'أنا هنا. تحب تحكي، نفهم حاجة سوا، ولا نرتّب يومك؟',
      name: 'nevoWelcomeMessage',
      desc: '',
      args: [],
    );
  }

  /// `كلام وسماع`
  String get nevoGroupTalkLabel {
    return Intl.message(
      'كلام وسماع',
      name: 'nevoGroupTalkLabel',
      desc: '',
      args: [],
    );
  }

  /// `حاسس إني تايه`
  String get nevoPromptLost {
    return Intl.message(
      'حاسس إني تايه',
      name: 'nevoPromptLost',
      desc: '',
      args: [],
    );
  }

  /// `عايز أفضفض بس`
  String get nevoPromptVent {
    return Intl.message(
      'عايز أفضفض بس',
      name: 'nevoPromptVent',
      desc: '',
      args: [],
    );
  }

  /// `المخطط (بأوامر عامية)`
  String get nevoGroupPlannerLabel {
    return Intl.message(
      'المخطط (بأوامر عامية)',
      name: 'nevoGroupPlannerLabel',
      desc: '',
      args: [],
    );
  }

  /// `عايز أذاكر يوم الجمعة من الساعة 5 لـ 7`
  String get nevoPromptFridayStudy {
    return Intl.message(
      'عايز أذاكر يوم الجمعة من الساعة 5 لـ 7',
      name: 'nevoPromptFridayStudy',
      desc: '',
      args: [],
    );
  }

  /// `ارتب يومي`
  String get nevoPromptOrganize {
    return Intl.message(
      'ارتب يومي',
      name: 'nevoPromptOrganize',
      desc: '',
      args: [],
    );
  }

  /// `خفف الخطة`
  String get nevoPromptLighten {
    return Intl.message(
      'خفف الخطة',
      name: 'nevoPromptLighten',
      desc: '',
      args: [],
    );
  }

  /// `مصادر`
  String get nevoGroupResourcesLabel {
    return Intl.message(
      'مصادر',
      name: 'nevoGroupResourcesLabel',
      desc: '',
      args: [],
    );
  }

  /// `عايز أفهم Atomic Habits`
  String get nevoPromptAtomicHabits {
    return Intl.message(
      'عايز أفهم Atomic Habits',
      name: 'nevoPromptAtomicHabits',
      desc: '',
      args: [],
    );
  }

  /// `اكتب رسالتك أو أمر للمخطط...`
  String get nevoInputHint {
    return Intl.message(
      'اكتب رسالتك أو أمر للمخطط...',
      name: 'nevoInputHint',
      desc: '',
      args: [],
    );
  }

  /// `ابعت`
  String get nevoSendButton {
    return Intl.message('ابعت', name: 'nevoSendButton', desc: '', args: []);
  }

  /// `الوضع: {mode}`
  String nevoModePrefix(String mode) {
    return Intl.message(
      'الوضع: $mode',
      name: 'nevoModePrefix',
      desc: '',
      args: [mode],
    );
  }

  /// `تلقائي`
  String get nevoModeAuto {
    return Intl.message('تلقائي', name: 'nevoModeAuto', desc: '', args: []);
  }

  /// `اسمعني بس`
  String get nevoModeListen {
    return Intl.message(
      'اسمعني بس',
      name: 'nevoModeListen',
      desc: '',
      args: [],
    );
  }

  /// `نفهم سوا`
  String get nevoModeReflect {
    return Intl.message(
      'نفهم سوا',
      name: 'nevoModeReflect',
      desc: '',
      args: [],
    );
  }

  /// `إرشاد`
  String get nevoModeGuide {
    return Intl.message('إرشاد', name: 'nevoModeGuide', desc: '', args: []);
  }

  /// `نرتب`
  String get nevoModeOrganize {
    return Intl.message('نرتب', name: 'nevoModeOrganize', desc: '', args: []);
  }

  /// `مصادر`
  String get nevoModeResources {
    return Intl.message('مصادر', name: 'nevoModeResources', desc: '', args: []);
  }

  /// `ابدأ من الأول`
  String get nevoResetChatButton {
    return Intl.message(
      'ابدأ من الأول',
      name: 'nevoResetChatButton',
      desc: '',
      args: [],
    );
  }

  /// `أوامر المخطط بتشتغل بـ NLU بقواعد وبتحتاج موافقتك قبل التنفيذ. الشات مش بيتحفظ، ونيفو رفيق تأمل ومش معالج نفسي.`
  String get nevoDisclaimer {
    return Intl.message(
      'أوامر المخطط بتشتغل بـ NLU بقواعد وبتحتاج موافقتك قبل التنفيذ. الشات مش بيتحفظ، ونيفو رفيق تأمل ومش معالج نفسي.',
      name: 'nevoDisclaimer',
      desc: '',
      args: [],
    );
  }

  /// `ضيفها للخطة`
  String get nevoActionAddToPlan {
    return Intl.message(
      'ضيفها للخطة',
      name: 'nevoActionAddToPlan',
      desc: '',
      args: [],
    );
  }

  /// `اختار أولوياتك`
  String get nevoActionChoosePriorities {
    return Intl.message(
      'اختار أولوياتك',
      name: 'nevoActionChoosePriorities',
      desc: '',
      args: [],
    );
  }

  /// `احفظه في المكتبة`
  String get nevoActionSaveLibrary {
    return Intl.message(
      'احفظه في المكتبة',
      name: 'nevoActionSaveLibrary',
      desc: '',
      args: [],
    );
  }

  /// `NLU بقواعد`
  String get nevoNluBadge {
    return Intl.message('NLU بقواعد', name: 'nevoNluBadge', desc: '', args: []);
  }

  /// `مستني موافقتك`
  String get nevoStatusPending {
    return Intl.message(
      'مستني موافقتك',
      name: 'nevoStatusPending',
      desc: '',
      args: [],
    );
  }

  /// `اتنفّذ`
  String get nevoStatusExecuted {
    return Intl.message(
      'اتنفّذ',
      name: 'nevoStatusExecuted',
      desc: '',
      args: [],
    );
  }

  /// `اتلغى`
  String get nevoStatusCancelled {
    return Intl.message(
      'اتلغى',
      name: 'nevoStatusCancelled',
      desc: '',
      args: [],
    );
  }

  /// `إضافة نشاط للمخطط`
  String get nevoProposalAddTitle {
    return Intl.message(
      'إضافة نشاط للمخطط',
      name: 'nevoProposalAddTitle',
      desc: '',
      args: [],
    );
  }

  /// `تعديل ميعاد نشاط`
  String get nevoProposalMoveTitle {
    return Intl.message(
      'تعديل ميعاد نشاط',
      name: 'nevoProposalMoveTitle',
      desc: '',
      args: [],
    );
  }

  /// `حذف نشاط من الخطة`
  String get nevoProposalDelTitle {
    return Intl.message(
      'حذف نشاط من الخطة',
      name: 'nevoProposalDelTitle',
      desc: '',
      args: [],
    );
  }

  /// `تعليم نشاط كمهم`
  String get nevoProposalPrioTitle {
    return Intl.message(
      'تعليم نشاط كمهم',
      name: 'nevoProposalPrioTitle',
      desc: '',
      args: [],
    );
  }

  /// `تحديث أولوياتك`
  String get nevoProposalAreaTitle {
    return Intl.message(
      'تحديث أولوياتك',
      name: 'nevoProposalAreaTitle',
      desc: '',
      args: [],
    );
  }

  /// `تخفيف خطة النهارده`
  String get nevoProposalLightTitle {
    return Intl.message(
      'تخفيف خطة النهارده',
      name: 'nevoProposalLightTitle',
      desc: '',
      args: [],
    );
  }

  /// `ترتيب خطة النهارده`
  String get nevoProposalOrgTitle {
    return Intl.message(
      'ترتيب خطة النهارده',
      name: 'nevoProposalOrgTitle',
      desc: '',
      args: [],
    );
  }

  /// `النشاط`
  String get nevoFieldActivity {
    return Intl.message(
      'النشاط',
      name: 'nevoFieldActivity',
      desc: '',
      args: [],
    );
  }

  /// `التاريخ`
  String get nevoFieldDate {
    return Intl.message('التاريخ', name: 'nevoFieldDate', desc: '', args: []);
  }

  /// `من`
  String get nevoFieldStartTime {
    return Intl.message('من', name: 'nevoFieldStartTime', desc: '', args: []);
  }

  /// `لـ`
  String get nevoFieldEndTime {
    return Intl.message('لـ', name: 'nevoFieldEndTime', desc: '', args: []);
  }

  /// `المدة (دقيقة)`
  String get nevoFieldDuration {
    return Intl.message(
      'المدة (دقيقة)',
      name: 'nevoFieldDuration',
      desc: '',
      args: [],
    );
  }

  /// `مهم`
  String get nevoFieldImportant {
    return Intl.message('مهم', name: 'nevoFieldImportant', desc: '', args: []);
  }

  /// `النشاط المستهدف`
  String get nevoFieldTarget {
    return Intl.message(
      'النشاط المستهدف',
      name: 'nevoFieldTarget',
      desc: '',
      args: [],
    );
  }

  /// `المجال`
  String get nevoFieldArea {
    return Intl.message('المجال', name: 'nevoFieldArea', desc: '', args: []);
  }

  /// `الأولويات الحالية`
  String get nevoFieldCurrentPriorities {
    return Intl.message(
      'الأولويات الحالية',
      name: 'nevoFieldCurrentPriorities',
      desc: '',
      args: [],
    );
  }

  /// `هيتشال`
  String get nevoFieldWillReplace {
    return Intl.message(
      'هيتشال',
      name: 'nevoFieldWillReplace',
      desc: '',
      args: [],
    );
  }

  /// `النهارده`
  String get nevoDateToday {
    return Intl.message('النهارده', name: 'nevoDateToday', desc: '', args: []);
  }

  /// `بكره`
  String get nevoDateTomorrow {
    return Intl.message('بكره', name: 'nevoDateTomorrow', desc: '', args: []);
  }

  /// `من غير ميعاد`
  String get nevoDateUnscheduled {
    return Intl.message(
      'من غير ميعاد',
      name: 'nevoDateUnscheduled',
      desc: '',
      args: [],
    );
  }

  /// `صباحًا`
  String get nevoTimeAm {
    return Intl.message('صباحًا', name: 'nevoTimeAm', desc: '', args: []);
  }

  /// `مساءً`
  String get nevoTimePm {
    return Intl.message('مساءً', name: 'nevoTimePm', desc: '', args: []);
  }

  /// `حدّد اليوم:`
  String get nevoMissingDateLabel {
    return Intl.message(
      'حدّد اليوم:',
      name: 'nevoMissingDateLabel',
      desc: '',
      args: [],
    );
  }

  /// `الوقت صباحًا ولا مساءً؟`
  String get nevoMissingAmPmLabel {
    return Intl.message(
      'الوقت صباحًا ولا مساءً؟',
      name: 'nevoMissingAmPmLabel',
      desc: '',
      args: [],
    );
  }

  /// `تقصد أي نشاط؟`
  String get nevoMissingTaskLabel {
    return Intl.message(
      'تقصد أي نشاط؟',
      name: 'nevoMissingTaskLabel',
      desc: '',
      args: [],
    );
  }

  /// `وصلت للحد الأقصى (٢) — اختار أولوية تتبدل:`
  String get nevoReplacePriorityLabel {
    return Intl.message(
      'وصلت للحد الأقصى (٢) — اختار أولوية تتبدل:',
      name: 'nevoReplacePriorityLabel',
      desc: '',
      args: [],
    );
  }

  /// `افتراضات: {text}`
  String nevoAssumptionsPrefix(String text) {
    return Intl.message(
      'افتراضات: $text',
      name: 'nevoAssumptionsPrefix',
      desc: '',
      args: [text],
    );
  }

  /// `مفيش حاجة هتتغير لحد ما تأكد.`
  String get nevoFooterApprovalNote {
    return Intl.message(
      'مفيش حاجة هتتغير لحد ما تأكد.',
      name: 'nevoFooterApprovalNote',
      desc: '',
      args: [],
    );
  }

  /// `نفّذ`
  String get nevoExecuteButton {
    return Intl.message('نفّذ', name: 'nevoExecuteButton', desc: '', args: []);
  }

  /// `إلغاء`
  String get nevoCancelButton {
    return Intl.message('إلغاء', name: 'nevoCancelButton', desc: '', args: []);
  }

  /// `اتنفّذ بموافقتك`
  String get nevoExecutedSnackbar {
    return Intl.message(
      'اتنفّذ بموافقتك',
      name: 'nevoExecutedSnackbar',
      desc: '',
      args: [],
    );
  }

  /// `تم الحفظ في مكتبتك`
  String get nevoSavedLibrarySnackbar {
    return Intl.message(
      'تم الحفظ في مكتبتك',
      name: 'nevoSavedLibrarySnackbar',
      desc: '',
      args: [],
    );
  }

  /// `أنا هنا. تحب تحكي ولا نرتّب يومك؟`
  String get nevoEmptyGreeting {
    return Intl.message(
      'أنا هنا. تحب تحكي ولا نرتّب يومك؟',
      name: 'nevoEmptyGreeting',
      desc: '',
      args: [],
    );
  }

  /// `وضع نيفو`
  String get nevoModeSheetTitle {
    return Intl.message(
      'وضع نيفو',
      name: 'nevoModeSheetTitle',
      desc: '',
      args: [],
    );
  }

  /// `عن نيفو`
  String get nevoInfoSheetTitle {
    return Intl.message(
      'عن نيفو',
      name: 'nevoInfoSheetTitle',
      desc: '',
      args: [],
    );
  }

  /// `تعديل`
  String get nevoEditProposalButton {
    return Intl.message(
      'تعديل',
      name: 'nevoEditProposalButton',
      desc: '',
      args: [],
    );
  }

  /// `تم`
  String get nevoHideEditButton {
    return Intl.message('تم', name: 'nevoHideEditButton', desc: '', args: []);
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
