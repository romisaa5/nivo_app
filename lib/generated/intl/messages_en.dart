// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(mins) => "${mins}m actual";

  static String m1(count, since) => "${count} logged sessions · since ${since}";

  static String m2(pct) => "Goals ${pct}%";

  static String m3(current, target) =>
      "${current} of ${target} sessions logged";

  static String m4(mins) => "${mins}m planned";

  static String m5(count) => "${count} sessions";

  static String m6(name) => "Welcome back, ${name}! Signed in successfully.";

  static String m7(hours) => "${hours}h";

  static String m8(duration) => "Actual time: ${duration}";

  static String m9(actual, planned) => "Actual: ${actual} of ${planned}";

  static String m10(score) => "Experimental ${score}/100";

  static String m11(count) => "${count}m";

  static String m12(count) => "${count}s";

  static String m13(goal) => "Clear goal: ${goal}";

  static String m14(count) => "Library (${count})";

  static String m15(step, minutes) => "Micro-step: ${step} · ${minutes}m";

  static String m16(stressDays, lowEnergyDays, highLoadDays) =>
      "Last 7 days: high stress on ${stressDays} days, low energy on ${lowEnergyDays} days, and high mental load on ${highLoadDays} days.";

  static String m17(count) => "Other areas (${count})";

  static String m18(count) => "Logged ${count} times in the last 7 days";

  static String m19(remaining, current, target) =>
      "Complete ${remaining} more sessions to unlock your focus patterns (${current} of ${target}).";

  static String m20(count) => "${count} focus sessions completed today";

  static String m21(minutes) => "${minutes}m";

  static String m22(avg) => "${avg} / 5";

  static String m23(done, total) => "${done} of ${total}";

  static String m24(name) => "Hi, ${name}";

  static String m25(hours, minutes) => "${hours}h ${minutes}m";

  static String m26(level) => "Focus ${level}/5";

  static String m27(hours) => "Phone yest. ${hours}h";

  static String m28(hours) => "Sleep ${hours}h";

  static String m29(level) => "Stress ${level}/5";

  static String m30(hours) => "Planned ${hours}h";

  static String m31(count) =>
      "And ${count} more in Planner. Not all of them are mandatory.";

  static String m32(title, days) =>
      "Nearest deadline: ${title} (${days}d left)";

  static String m33(days) => "${days}-day study streak";

  static String m34(area) => "Area: ${area}";

  static String m35(title) => "Deleted \"${title}\"";

  static String m36(priorities) => "Your priorities: ${priorities}.";

  static String m37(text) => "Assumptions: ${text}";

  static String m38(mode) => "Mode: ${mode}";

  static String m39(used, cap) => "${used} of ${cap}m";

  static String m40(minutes) => "Logged · ${minutes}m";

  static String m41(title) => "Study session: ${title}";

  static String m42(days) => "${days}d left";

  static String m43(days) => "${days}d ago";

  static String m44(hours) => "${hours}h";

  static String m45(due) => "Due ${due}";

  static String m46(count) => "${count} priorities";

  static String m47(count) => "${count} sessions";

  static String m48(days) => "${days}d streak";

  static String m49(mins) => "${mins} min";

  static String m50(count) => "Your Interactions (${count})";

  static String m51(pct) => "${pct}% match";

  static String m52(count) => "Show More (${count})";

  static String m53(tab) => "The ${tab} screen is currently being prepared.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "analyticsAccuracyNote": MessageLookupByLibrary.simpleMessage(
      "As your log grows toward 40 sessions, these patterns grow noticeably clearer.",
    ),
    "analyticsActualLabel": m0,
    "analyticsBestPeriodChip": MessageLookupByLibrary.simpleMessage(
      "Your Peak",
    ),
    "analyticsCompDuration": MessageLookupByLibrary.simpleMessage("Duration"),
    "analyticsCompFocus": MessageLookupByLibrary.simpleMessage("Focus"),
    "analyticsCompGoals": MessageLookupByLibrary.simpleMessage("Goals"),
    "analyticsConditionsTitle": MessageLookupByLibrary.simpleMessage(
      "Session Conditions Comparison",
    ),
    "analyticsDataCountSubtitle": m1,
    "analyticsDataGoodChip": MessageLookupByLibrary.simpleMessage("Solid Data"),
    "analyticsDataStarterChip": MessageLookupByLibrary.simpleMessage(
      "Early Patterns",
    ),
    "analyticsDemoLocked": MessageLookupByLibrary.simpleMessage(
      "Preview: 14 sessions",
    ),
    "analyticsDemoUnlocked": MessageLookupByLibrary.simpleMessage(
      "Preview: 42 sessions",
    ),
    "analyticsDurationBucketsTitle": MessageLookupByLibrary.simpleMessage(
      "Focus & Goal Rate by Length",
    ),
    "analyticsFactorsTitle": MessageLookupByLibrary.simpleMessage(
      "Top Focus Factors",
    ),
    "analyticsGoalLabel": m2,
    "analyticsInfoTooltip": MessageLookupByLibrary.simpleMessage(
      "How it works",
    ),
    "analyticsLegendAvg": MessageLookupByLibrary.simpleMessage("Moving avg"),
    "analyticsLegendSession": MessageLookupByLibrary.simpleMessage("Session"),
    "analyticsLockedBadge": MessageLookupByLibrary.simpleMessage(
      "Not enough data",
    ),
    "analyticsLockedBody": MessageLookupByLibrary.simpleMessage(
      "Log a few more sessions at your own pace and we\'ll uncover your true peak windows and focus rhythms without guesswork.",
    ),
    "analyticsLockedPreviewTitle": MessageLookupByLibrary.simpleMessage(
      "What you\'ll unlock",
    ),
    "analyticsLockedProgress": m3,
    "analyticsLowSampleHint": MessageLookupByLibrary.simpleMessage(
      "< 5 sessions",
    ),
    "analyticsMethodBody": MessageLookupByLibrary.simpleMessage(
      "These insights are computed locally from your logged focus sessions.\n• The moving average line smooths day-to-day variance to reveal steady trends.\n• Time blocks with fewer than 5 sessions appear dimmed until enough samples accumulate.\n• We unlock full pattern cards once you reach 20 logged sessions.",
    ),
    "analyticsMethodTitle": MessageLookupByLibrary.simpleMessage(
      "How is this calculated?",
    ),
    "analyticsPlannedLabel": m4,
    "analyticsPlannedVsActualTitle": MessageLookupByLibrary.simpleMessage(
      "Planned vs Actual Duration",
    ),
    "analyticsPreviewDurDesc": MessageLookupByLibrary.simpleMessage(
      "Ideal session length & planned vs actual adherence",
    ),
    "analyticsPreviewDurTitle": MessageLookupByLibrary.simpleMessage(
      "Duration",
    ),
    "analyticsPreviewFacDesc": MessageLookupByLibrary.simpleMessage(
      "How phone distance, energy, stress & caffeine shape focus",
    ),
    "analyticsPreviewFacTitle": MessageLookupByLibrary.simpleMessage(
      "Focus & Distractions",
    ),
    "analyticsPreviewTimeDesc": MessageLookupByLibrary.simpleMessage(
      "Peak hours where you concentrate and finish goals best",
    ),
    "analyticsPreviewTimeTitle": MessageLookupByLibrary.simpleMessage(
      "Time of Day",
    ),
    "analyticsPreviewTrendDesc": MessageLookupByLibrary.simpleMessage(
      "How your focus evolves over recent sessions vs earlier",
    ),
    "analyticsPreviewTrendTitle": MessageLookupByLibrary.simpleMessage("Trend"),
    "analyticsRecentComparisonTitle": MessageLookupByLibrary.simpleMessage(
      "Last 10 vs Earlier",
    ),
    "analyticsRecentSubtitle": MessageLookupByLibrary.simpleMessage(
      "Earlier ← Last 10",
    ),
    "analyticsSeeRecsButton": MessageLookupByLibrary.simpleMessage(
      "See Recommendations",
    ),
    "analyticsSessionsShort": m5,
    "analyticsTabDuration": MessageLookupByLibrary.simpleMessage("Duration"),
    "analyticsTabFocus": MessageLookupByLibrary.simpleMessage("Focus"),
    "analyticsTabTime": MessageLookupByLibrary.simpleMessage("Time"),
    "analyticsTabTrend": MessageLookupByLibrary.simpleMessage("Trend"),
    "analyticsTimeOfDayTitle": MessageLookupByLibrary.simpleMessage(
      "Performance by Time of Day",
    ),
    "analyticsTitle": MessageLookupByLibrary.simpleMessage(
      "Personal Analytics",
    ),
    "analyticsToRecsTitle": MessageLookupByLibrary.simpleMessage(
      "From Analysis to Recommendations",
    ),
    "analyticsTopInsightsTitle": MessageLookupByLibrary.simpleMessage(
      "Top Insights",
    ),
    "analyticsTrendChartTitle": MessageLookupByLibrary.simpleMessage(
      "Focus Trend Across Sessions",
    ),
    "analyticsTrendImprovingChip": MessageLookupByLibrary.simpleMessage(
      "Improving",
    ),
    "analyticsWeeklySessionsTitle": MessageLookupByLibrary.simpleMessage(
      "Weekly Sessions",
    ),
    "apiErrorNoInternet": MessageLookupByLibrary.simpleMessage(
      "No internet connection. Please check your network.",
    ),
    "apiErrorServer": MessageLookupByLibrary.simpleMessage(
      "Server encountered a temporary issue. Please try again.",
    ),
    "apiErrorTimeout": MessageLookupByLibrary.simpleMessage(
      "Server took too long to respond. Please try again.",
    ),
    "apiErrorUnauthorized": MessageLookupByLibrary.simpleMessage(
      "API authorization failed.",
    ),
    "apiErrorUnknown": MessageLookupByLibrary.simpleMessage(
      "Unexpected network error occurred.",
    ),
    "apiErrorValidation": MessageLookupByLibrary.simpleMessage(
      "Input values could not be validated.",
    ),
    "areaFitDesc": MessageLookupByLibrary.simpleMessage(
      "Gentle care for your body and movement to support focus.",
    ),
    "areaFitMicroStep": MessageLookupByLibrary.simpleMessage(
      "Light walk away from screens",
    ),
    "areaFitTitle": MessageLookupByLibrary.simpleMessage("Health & Fitness"),
    "areaHabDesc": MessageLookupByLibrary.simpleMessage(
      "Building steady tiny steps matters far more than perfection.",
    ),
    "areaHabMicroStep": MessageLookupByLibrary.simpleMessage(
      "Smallest version of the habit",
    ),
    "areaHabTitle": MessageLookupByLibrary.simpleMessage("Habits & Discipline"),
    "areaLearnDesc": MessageLookupByLibrary.simpleMessage(
      "Grow your understanding and skills at your own pace and energy.",
    ),
    "areaLearnMicroStep": MessageLookupByLibrary.simpleMessage(
      "Summarize one key idea",
    ),
    "areaLearnTitle": MessageLookupByLibrary.simpleMessage(
      "Learning & Knowledge",
    ),
    "areaMindDesc": MessageLookupByLibrary.simpleMessage(
      "Understand how you think calmly, without harsh self-judgment.",
    ),
    "areaMindMicroStep": MessageLookupByLibrary.simpleMessage(
      "One gentle check-in question",
    ),
    "areaMindTitle": MessageLookupByLibrary.simpleMessage(
      "Self-Awareness & Mindset",
    ),
    "areaRelDesc": MessageLookupByLibrary.simpleMessage(
      "Warm connection and healthy boundaries with people around you.",
    ),
    "areaRelMicroStep": MessageLookupByLibrary.simpleMessage(
      "Send a quick check-in note",
    ),
    "areaRelTitle": MessageLookupByLibrary.simpleMessage(
      "Communication & Relationships",
    ),
    "areaSpiDesc": MessageLookupByLibrary.simpleMessage(
      "Quiet moments of meaning and reflection in your own way.",
    ),
    "areaSpiMicroStep": MessageLookupByLibrary.simpleMessage(
      "3 quiet minutes of gratitude",
    ),
    "areaSpiTitle": MessageLookupByLibrary.simpleMessage(
      "Spirituality (Optional)",
    ),
    "areaWellDesc": MessageLookupByLibrary.simpleMessage(
      "A calm space to check in on your peace of mind and ease daily pressure.",
    ),
    "areaWellMicroStep": MessageLookupByLibrary.simpleMessage(
      "4-7-8 slow breathing",
    ),
    "areaWellTitle": MessageLookupByLibrary.simpleMessage("Mental Health"),
    "authBrandName": MessageLookupByLibrary.simpleMessage("NIVO"),
    "authCreateAccountBubble": MessageLookupByLibrary.simpleMessage(
      "Tell me who you are so I know you.",
    ),
    "authCreateAccountButton": MessageLookupByLibrary.simpleMessage(
      "Create Account",
    ),
    "authCreateAccountLink": MessageLookupByLibrary.simpleMessage(
      "Create account",
    ),
    "authCreateAccountSubtitle": MessageLookupByLibrary.simpleMessage(
      "Log your study sessions and discover your focus patterns.",
    ),
    "authCreateAccountTitle": MessageLookupByLibrary.simpleMessage(
      "Create new account",
    ),
    "authCreateEmailHint": MessageLookupByLibrary.simpleMessage(
      "eman_focus@example.com",
    ),
    "authEmailInvalidError": MessageLookupByLibrary.simpleMessage(
      "Enter a valid email, like name@example.com",
    ),
    "authEmailLabel": MessageLookupByLibrary.simpleMessage("Email or Username"),
    "authEmailRequiredError": MessageLookupByLibrary.simpleMessage(
      "Please enter your email address",
    ),
    "authErrorEmailInUse": MessageLookupByLibrary.simpleMessage(
      "This email is already registered.",
    ),
    "authErrorInvalidCredential": MessageLookupByLibrary.simpleMessage(
      "Invalid email or password.",
    ),
    "authErrorInvalidEmail": MessageLookupByLibrary.simpleMessage(
      "The email address format is invalid.",
    ),
    "authErrorNetwork": MessageLookupByLibrary.simpleMessage(
      "Network error. Please check your connection and try again.",
    ),
    "authErrorNotConfigured": MessageLookupByLibrary.simpleMessage(
      "Firebase Authentication is not configured or enabled yet for this project.",
    ),
    "authErrorOperationNotAllowed": MessageLookupByLibrary.simpleMessage(
      "Email/Password sign-in is not enabled yet in Firebase Authentication.",
    ),
    "authErrorTooManyRequests": MessageLookupByLibrary.simpleMessage(
      "Too many attempts. Please wait a moment and try again.",
    ),
    "authErrorUnknown": MessageLookupByLibrary.simpleMessage(
      "An unexpected error occurred. Please try again.",
    ),
    "authErrorUserDisabled": MessageLookupByLibrary.simpleMessage(
      "This account has been disabled.",
    ),
    "authErrorUserNotFound": MessageLookupByLibrary.simpleMessage(
      "No account found with this email.",
    ),
    "authErrorWeakPassword": MessageLookupByLibrary.simpleMessage(
      "Password is too weak. Use at least 6 characters.",
    ),
    "authErrorWrongPassword": MessageLookupByLibrary.simpleMessage(
      "Incorrect password. Please try again.",
    ),
    "authFirstTimePrompt": MessageLookupByLibrary.simpleMessage(
      "First time here? ",
    ),
    "authFullNameHint": MessageLookupByLibrary.simpleMessage("e.g. Eman Ahmed"),
    "authFullNameLabel": MessageLookupByLibrary.simpleMessage("Full Name"),
    "authGoogleBetaButton": MessageLookupByLibrary.simpleMessage(
      "Continue with Google (Beta)",
    ),
    "authGoogleBetaUnavailable": MessageLookupByLibrary.simpleMessage(
      "Google sign-in (Beta) is coming soon.",
    ),
    "authHaveAccountPrompt": MessageLookupByLibrary.simpleMessage(
      "Already have an account? ",
    ),
    "authLoginBubble": MessageLookupByLibrary.simpleMessage(
      "You\'re back! Your Nivo was waiting for you.",
    ),
    "authLoginButton": MessageLookupByLibrary.simpleMessage("Sign In"),
    "authLoginEmailHint": MessageLookupByLibrary.simpleMessage(
      "name@example.com",
    ),
    "authLoginSubtitle": MessageLookupByLibrary.simpleMessage(
      "Sign in and continue your study.",
    ),
    "authLoginSuccessFallback": MessageLookupByLibrary.simpleMessage(
      "Signed in successfully!",
    ),
    "authLoginSuccessMessage": m6,
    "authLoginTitle": MessageLookupByLibrary.simpleMessage("Welcome back"),
    "authNameLengthError": MessageLookupByLibrary.simpleMessage(
      "Name must be at least 2 characters",
    ),
    "authNameRequiredError": MessageLookupByLibrary.simpleMessage(
      "Please enter your full name",
    ),
    "authPasswordHint": MessageLookupByLibrary.simpleMessage("••••••••••"),
    "authPasswordLabel": MessageLookupByLibrary.simpleMessage("Password"),
    "authPasswordMinLengthError": MessageLookupByLibrary.simpleMessage(
      "Password must be at least 6 characters",
    ),
    "authPasswordRequiredError": MessageLookupByLibrary.simpleMessage(
      "Please enter your password",
    ),
    "authRegisterSuccessMessage": MessageLookupByLibrary.simpleMessage(
      "Your account has been created successfully!",
    ),
    "authSignInLink": MessageLookupByLibrary.simpleMessage("Sign in"),
    "authSignedOutMessage": MessageLookupByLibrary.simpleMessage(
      "Signed out successfully.",
    ),
    "checkInBackButton": MessageLookupByLibrary.simpleMessage("Back"),
    "checkInBubbleDefault": MessageLookupByLibrary.simpleMessage(
      "Every number here helps me understand your day better.",
    ),
    "checkInBubbleHighFocus": MessageLookupByLibrary.simpleMessage(
      "Your focus is sharp today — great chance for a deep session!",
    ),
    "checkInBubbleHighStress": MessageLookupByLibrary.simpleMessage(
      "Stress feels high — start with an easy win to build momentum.",
    ),
    "checkInBubbleLowFocus": MessageLookupByLibrary.simpleMessage(
      "Focus feels low today? That\'s okay, start with something light.",
    ),
    "checkInBubbleLowSleep": MessageLookupByLibrary.simpleMessage(
      "Low sleep today. Keep sessions shorter and take more breaks.",
    ),
    "checkInBubbleLowStress": MessageLookupByLibrary.simpleMessage(
      "Calm and steady! Great time to tackle an important task.",
    ),
    "checkInCalculateButton": MessageLookupByLibrary.simpleMessage(
      "Calculate Experimental Estimate",
    ),
    "checkInFocusQuestion": MessageLookupByLibrary.simpleMessage(
      "Current Focus Level (1 Very Distracted — 5 Deeply Focused)",
    ),
    "checkInHoursUnit": m7,
    "checkInPhoneQuestion": MessageLookupByLibrary.simpleMessage(
      "Phone screen time yesterday?",
    ),
    "checkInSleepQuestion": MessageLookupByLibrary.simpleMessage(
      "How many hours did you sleep?",
    ),
    "checkInStressQuestion": MessageLookupByLibrary.simpleMessage(
      "Current stress level (1 calm — 5 very stressed)",
    ),
    "checkInStudyQuestion": MessageLookupByLibrary.simpleMessage(
      "Total study hours planned today?",
    ),
    "checkInSubtitle": MessageLookupByLibrary.simpleMessage(
      "Once a day. You can edit it later and your estimate updates.",
    ),
    "checkInTitle": MessageLookupByLibrary.simpleMessage("Daily Check-in"),
    "checkInUpdatedSnackbar": MessageLookupByLibrary.simpleMessage(
      "Estimate updated",
    ),
    "firestoreSyncError": MessageLookupByLibrary.simpleMessage(
      "Could not sync changes to cloud. Check your connection.",
    ),
    "focusAbandonBubble": MessageLookupByLibrary.simpleMessage(
      "Totally okay. Sometimes pausing early is the smartest move.",
    ),
    "focusAbandonButton": MessageLookupByLibrary.simpleMessage("Stop Session"),
    "focusAbandonConfirmDesc": MessageLookupByLibrary.simpleMessage(
      "You can log the time studied as abandoned or discard it.",
    ),
    "focusAbandonConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "Stop session now?",
    ),
    "focusAbandonConfirmYes": MessageLookupByLibrary.simpleMessage(
      "Stop Session",
    ),
    "focusAbandonDurationLabel": m8,
    "focusAbandonNote": MessageLookupByLibrary.simpleMessage(
      "Logging stopped sessions helps Nevo learn what interrupts your focus without judgment.",
    ),
    "focusAbandonTitle": MessageLookupByLibrary.simpleMessage(
      "Session Stopped",
    ),
    "focusAbandonedChip": MessageLookupByLibrary.simpleMessage("Abandoned"),
    "focusActualVsPlanned": m9,
    "focusAfterAbandonedNote": MessageLookupByLibrary.simpleMessage(
      "Logged as abandoned and excluded from goal completion.",
    ),
    "focusAfterCardTitle": MessageLookupByLibrary.simpleMessage(
      "After — Focus & Goal Outcome",
    ),
    "focusBackButton": MessageLookupByLibrary.simpleMessage("Back"),
    "focusBeforeCardTitle": MessageLookupByLibrary.simpleMessage(
      "Before — Today\'s Estimate",
    ),
    "focusBeforeEmptyNote": MessageLookupByLibrary.simpleMessage(
      "No daily check-in recorded today for comparison.",
    ),
    "focusBreaks0": MessageLookupByLibrary.simpleMessage("0"),
    "focusBreaks1": MessageLookupByLibrary.simpleMessage("1"),
    "focusBreaks2": MessageLookupByLibrary.simpleMessage("2"),
    "focusBreaks3Plus": MessageLookupByLibrary.simpleMessage("3+"),
    "focusBreaksLabel": MessageLookupByLibrary.simpleMessage("Breaks Taken"),
    "focusCaffeineLabel": MessageLookupByLibrary.simpleMessage("Caffeine"),
    "focusCaffeineNo": MessageLookupByLibrary.simpleMessage("No"),
    "focusCaffeineYes": MessageLookupByLibrary.simpleMessage("Had some"),
    "focusCheer1": MessageLookupByLibrary.simpleMessage(
      "Going steady… one step at a time.",
    ),
    "focusCheer2": MessageLookupByLibrary.simpleMessage(
      "Present focus matters more than speed.",
    ),
    "focusCheer3": MessageLookupByLibrary.simpleMessage(
      "Keep the phone aside and stay in flow.",
    ),
    "focusCheer4": MessageLookupByLibrary.simpleMessage(
      "You\'re doing great, keep going!",
    ),
    "focusCheer5": MessageLookupByLibrary.simpleMessage(
      "Small focused minutes add up fast.",
    ),
    "focusCheer6": MessageLookupByLibrary.simpleMessage(
      "I\'m staying quiet, cheering you on!",
    ),
    "focusComparisonHigh": MessageLookupByLibrary.simpleMessage(
      "Your actual focus beat today\'s estimate! Keep this rhythm going.",
    ),
    "focusComparisonLow": MessageLookupByLibrary.simpleMessage(
      "Distractions or fatigue had an impact — try a shorter block next time.",
    ),
    "focusComparisonMatched": MessageLookupByLibrary.simpleMessage(
      "Your session lined up closely with today\'s estimate.",
    ),
    "focusCompletedEarlyTitle": MessageLookupByLibrary.simpleMessage(
      "Session Finished",
    ),
    "focusCompletedFullTitle": MessageLookupByLibrary.simpleMessage(
      "Completed full duration!",
    ),
    "focusConditionsTitle": MessageLookupByLibrary.simpleMessage(
      "Your State During Session",
    ),
    "focusConfigSectionTitle": MessageLookupByLibrary.simpleMessage(
      "The Session",
    ),
    "focusDifficultyLabel": MessageLookupByLibrary.simpleMessage(
      "Task Difficulty (optional)",
    ),
    "focusDiscardSessionButton": MessageLookupByLibrary.simpleMessage(
      "Discard",
    ),
    "focusDistractions0": MessageLookupByLibrary.simpleMessage("0"),
    "focusDistractions1To2": MessageLookupByLibrary.simpleMessage("1–2"),
    "focusDistractions3To5": MessageLookupByLibrary.simpleMessage("3–5"),
    "focusDistractions6Plus": MessageLookupByLibrary.simpleMessage("6+"),
    "focusDistractionsLabel": MessageLookupByLibrary.simpleMessage(
      "Distractions",
    ),
    "focusDurationLabel": MessageLookupByLibrary.simpleMessage(
      "Duration (minutes)",
    ),
    "focusEnergyLabel": MessageLookupByLibrary.simpleMessage("Energy"),
    "focusEnergyLegend": MessageLookupByLibrary.simpleMessage(
      "1 Drained — 5 Full",
    ),
    "focusEstimateChip": m10,
    "focusEstimateWithout": MessageLookupByLibrary.simpleMessage("No estimate"),
    "focusFinishEarlyButton": MessageLookupByLibrary.simpleMessage(
      "Finished Early",
    ),
    "focusGoalHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Solve 10 problems",
    ),
    "focusGoalLabel": MessageLookupByLibrary.simpleMessage(
      "Session goal (optional)",
    ),
    "focusGoalOutcomeLabel": MessageLookupByLibrary.simpleMessage(
      "Goal Outcome",
    ),
    "focusHistoryAction": MessageLookupByLibrary.simpleMessage("History"),
    "focusHistoryEmpty": MessageLookupByLibrary.simpleMessage(
      "No sessions logged yet. Start your first focus session!",
    ),
    "focusHistoryTitle": MessageLookupByLibrary.simpleMessage(
      "Session History",
    ),
    "focusHomeAction": MessageLookupByLibrary.simpleMessage("Home"),
    "focusHungerFull": MessageLookupByLibrary.simpleMessage("Full"),
    "focusHungerHungry": MessageLookupByLibrary.simpleMessage("Hungry"),
    "focusHungerLabel": MessageLookupByLibrary.simpleMessage("Hunger"),
    "focusInProgressTopBar": MessageLookupByLibrary.simpleMessage(
      "Session in progress",
    ),
    "focusLogAbandonedButton": MessageLookupByLibrary.simpleMessage(
      "Log as Abandoned",
    ),
    "focusMinutesShort": m11,
    "focusNewSessionAction": MessageLookupByLibrary.simpleMessage(
      "New Session",
    ),
    "focusNextStepTitle": MessageLookupByLibrary.simpleMessage("Next Step"),
    "focusOutcomeMet": MessageLookupByLibrary.simpleMessage("Goal Met"),
    "focusOutcomeMissed": MessageLookupByLibrary.simpleMessage("Not Finished"),
    "focusOutcomePartial": MessageLookupByLibrary.simpleMessage(
      "Partially Met",
    ),
    "focusPhoneAway": MessageLookupByLibrary.simpleMessage("Away from me"),
    "focusPhoneLabel": MessageLookupByLibrary.simpleMessage("Phone Location"),
    "focusPhoneNearby": MessageLookupByLibrary.simpleMessage("Nearby"),
    "focusPreRecChip": MessageLookupByLibrary.simpleMessage("Suggestion"),
    "focusPreRecTitle": MessageLookupByLibrary.simpleMessage(
      "Before You Start",
    ),
    "focusRatingLabel": MessageLookupByLibrary.simpleMessage("Focus Rating"),
    "focusReflectionTitle": MessageLookupByLibrary.simpleMessage(
      "Tell me how the session went",
    ),
    "focusRemainingLabel": MessageLookupByLibrary.simpleMessage("Remaining"),
    "focusSaveButton": MessageLookupByLibrary.simpleMessage("Save Session"),
    "focusSavedSnackbar": MessageLookupByLibrary.simpleMessage("Session saved"),
    "focusSecondsShort": m12,
    "focusSetupBubbleDefault": MessageLookupByLibrary.simpleMessage(
      "Pick your task type and duration, and I\'ll stay quietly by your side.",
    ),
    "focusSetupBubbleHighStress": MessageLookupByLibrary.simpleMessage(
      "Stress feels high — 25 minutes is enough for a calm start.",
    ),
    "focusSetupBubblePhoneNearby": MessageLookupByLibrary.simpleMessage(
      "Since your phone is nearby, try flipping it face-down or moving it away.",
    ),
    "focusSetupBubbleReadyLong": MessageLookupByLibrary.simpleMessage(
      "Great energy and phone away! A deep focus session awaits.",
    ),
    "focusSetupBubbleWithGoal": m13,
    "focusSetupSubtitle": MessageLookupByLibrary.simpleMessage(
      "Set your goal and focus duration so Nevo can pace with you.",
    ),
    "focusSetupTitle": MessageLookupByLibrary.simpleMessage("Session Setup"),
    "focusSpeedDemoBadge": MessageLookupByLibrary.simpleMessage(
      "Fast Demo: 1s = 1m",
    ),
    "focusSpeedToggleFast": MessageLookupByLibrary.simpleMessage(
      "Normal Speed (1x)",
    ),
    "focusSpeedToggleNormal": MessageLookupByLibrary.simpleMessage(
      "Speed Up Demo (60x)",
    ),
    "focusStartButton": MessageLookupByLibrary.simpleMessage(
      "Start Focus Session",
    ),
    "focusStateSectionTitle": MessageLookupByLibrary.simpleMessage(
      "Your State Right Now",
    ),
    "focusStressLabel": MessageLookupByLibrary.simpleMessage("Stress"),
    "focusStressLegend": MessageLookupByLibrary.simpleMessage(
      "1 Calm — 5 Very stressed",
    ),
    "focusSummaryBreaksStat": MessageLookupByLibrary.simpleMessage("Breaks"),
    "focusSummaryDistractionsStat": MessageLookupByLibrary.simpleMessage(
      "Distractions",
    ),
    "focusSummaryDurationStat": MessageLookupByLibrary.simpleMessage(
      "Actual Duration",
    ),
    "focusSummaryFocusStat": MessageLookupByLibrary.simpleMessage(
      "Recorded Focus",
    ),
    "focusSummaryTitle": MessageLookupByLibrary.simpleMessage(
      "Session Summary",
    ),
    "focusTaskProblems": MessageLookupByLibrary.simpleMessage(
      "Problem Solving",
    ),
    "focusTaskReading": MessageLookupByLibrary.simpleMessage("Reading"),
    "focusTaskReview": MessageLookupByLibrary.simpleMessage("Review"),
    "focusTaskSummary": MessageLookupByLibrary.simpleMessage("Summarizing"),
    "focusTaskTypeLabel": MessageLookupByLibrary.simpleMessage("Task Type"),
    "growthDoneButton": MessageLookupByLibrary.simpleMessage("Done"),
    "growthEditAreasButton": MessageLookupByLibrary.simpleMessage("Edit Areas"),
    "growthIDidItButton": MessageLookupByLibrary.simpleMessage("I Did It"),
    "growthIDidItSnackbar": MessageLookupByLibrary.simpleMessage(
      "Logged. Nobody is judging you.",
    ),
    "growthLibraryButton": m14,
    "growthManageSheetSubtitle": MessageLookupByLibrary.simpleMessage(
      "Toggle what matters to you and star up to 2 priorities.",
    ),
    "growthManageSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Choose Areas & Priorities",
    ),
    "growthMicroStepBadge": m15,
    "growthMoodChartTitle": MessageLookupByLibrary.simpleMessage(
      "Mood Over Days",
    ),
    "growthMoodFromLogsChip": MessageLookupByLibrary.simpleMessage(
      "From your logs",
    ),
    "growthMoodNotEnoughLogs": MessageLookupByLibrary.simpleMessage(
      "Log your mood on Home for at least 3 days to reveal a gentle summary here.",
    ),
    "growthMoodSummary": m16,
    "growthNoActiveAreasSubtitle": MessageLookupByLibrary.simpleMessage(
      "Enable at least one area inside Edit Areas to begin.",
    ),
    "growthNoPrioritiesSubtitle": MessageLookupByLibrary.simpleMessage(
      "Tap Edit Areas and star 1 or 2 areas so they appear here.",
    ),
    "growthNoPrioritiesTitle": MessageLookupByLibrary.simpleMessage(
      "No priorities starred yet",
    ),
    "growthOtherAreasToggle": m17,
    "growthPrioritiesSectionTitle": MessageLookupByLibrary.simpleMessage(
      "Current Priorities",
    ),
    "growthPriorityChip": MessageLookupByLibrary.simpleMessage("Priority"),
    "growthPriorityLimitSnackbar": MessageLookupByLibrary.simpleMessage(
      "Up to 2 priorities only, so things stay calm",
    ),
    "growthRecAlreadySavedSnackbar": MessageLookupByLibrary.simpleMessage(
      "Already saved in your Library",
    ),
    "growthRecKindHabit": MessageLookupByLibrary.simpleMessage("Habit"),
    "growthRecKindTechnique": MessageLookupByLibrary.simpleMessage("Technique"),
    "growthRecsAllButton": MessageLookupByLibrary.simpleMessage(
      "All Recommendations",
    ),
    "growthRecsAnalyticsButton": MessageLookupByLibrary.simpleMessage(
      "Personal Analytics",
    ),
    "growthRecsEmpty": MessageLookupByLibrary.simpleMessage(
      "No active suggestions right now — enable more areas or check back later.",
    ),
    "growthRecsTitle": MessageLookupByLibrary.simpleMessage(
      "Suggested for You",
    ),
    "growthReflectionDeletedSnackbar": MessageLookupByLibrary.simpleMessage(
      "Note deleted",
    ),
    "growthReflectionEmpty": MessageLookupByLibrary.simpleMessage(
      "No reflections yet — a quiet space just for you.",
    ),
    "growthReflectionHint": MessageLookupByLibrary.simpleMessage(
      "Write what\'s on your mind (optional)",
    ),
    "growthReflectionLocalChip": MessageLookupByLibrary.simpleMessage(
      "Stored locally only",
    ),
    "growthReflectionSaveButton": MessageLookupByLibrary.simpleMessage("Save"),
    "growthReflectionSavedSnackbar": MessageLookupByLibrary.simpleMessage(
      "Reflection saved locally",
    ),
    "growthReflectionTitle": MessageLookupByLibrary.simpleMessage(
      "Personal Reflection",
    ),
    "growthSevenDayProgress": m18,
    "growthSpiOptionalNote": MessageLookupByLibrary.simpleMessage(
      "You decide what to track — no guilt if you skip anything.",
    ),
    "growthSubtitle": MessageLookupByLibrary.simpleMessage(
      "Pick what matters to you — you never need all of them.",
    ),
    "growthTabMoodReflections": MessageLookupByLibrary.simpleMessage(
      "Mood & Reflections",
    ),
    "growthTabMyAreas": MessageLookupByLibrary.simpleMessage("My Areas"),
    "growthTitle": MessageLookupByLibrary.simpleMessage("My Growth"),
    "homeAllHistoryButton": MessageLookupByLibrary.simpleMessage(
      "Full history",
    ),
    "homeAllRecsButton": MessageLookupByLibrary.simpleMessage(
      "All recommendations",
    ),
    "homeAnalyticsLockedText": m19,
    "homeAnalyticsTitle": MessageLookupByLibrary.simpleMessage(
      "Personal focus patterns",
    ),
    "homeAnalyticsViewDetailsButton": MessageLookupByLibrary.simpleMessage(
      "View details",
    ),
    "homeAnalyticsViewFullButton": MessageLookupByLibrary.simpleMessage(
      "View full analysis",
    ),
    "homeAvgFocusLabel": MessageLookupByLibrary.simpleMessage("Avg focus"),
    "homeCheckInEmptyDescription": MessageLookupByLibrary.simpleMessage(
      "Answer 5 quick questions about sleep, stress, focus, and today\'s plan for an experimental estimate.",
    ),
    "homeCompletedSessionsToday": m20,
    "homeDefaultUserName": MessageLookupByLibrary.simpleMessage("Ahmed"),
    "homeDemoChip": MessageLookupByLibrary.simpleMessage("Demo"),
    "homeDurationMinutes": m21,
    "homeEditCheckInButton": MessageLookupByLibrary.simpleMessage(
      "Edit check-in",
    ),
    "homeEnergyLabel": MessageLookupByLibrary.simpleMessage("Energy"),
    "homeEnergyLegend": MessageLookupByLibrary.simpleMessage(
      "1 Drained — 5 Full",
    ),
    "homeExperimentalChip": MessageLookupByLibrary.simpleMessage(
      "Experimental",
    ),
    "homeFeaturedRecHeader": MessageLookupByLibrary.simpleMessage(
      "One pick for you",
    ),
    "homeFocusRatio": m22,
    "homeGoalsAchievedLabel": MessageLookupByLibrary.simpleMessage(
      "Goals achieved",
    ),
    "homeGoalsRatio": m23,
    "homeGreeting": m24,
    "homeHideButton": MessageLookupByLibrary.simpleMessage("Hide"),
    "homeHoursMinutes": m25,
    "homeMentalLoadLabel": MessageLookupByLibrary.simpleMessage("Mental Load"),
    "homeMentalLoadLegend": MessageLookupByLibrary.simpleMessage(
      "1 Light — 5 Overloaded",
    ),
    "homeMentalLoadToggle": MessageLookupByLibrary.simpleMessage(
      "Add: Mental Load (optional)",
    ),
    "homeMetricFocus": m26,
    "homeMetricPhone": m27,
    "homeMetricSleep": m28,
    "homeMetricStress": m29,
    "homeMetricStudy": m30,
    "homeMoodBubbleDefault": MessageLookupByLibrary.simpleMessage(
      "Good morning! How are your mood and energy feeling today?",
    ),
    "homeMoodBubbleHeavyDay": MessageLookupByLibrary.simpleMessage(
      "Sounds like a heavy day. Take it one small step at a time.",
    ),
    "homeMoodBubbleLogged": MessageLookupByLibrary.simpleMessage(
      "Got it, logged. We\'ll pace with how you\'re feeling.",
    ),
    "homeMoodLabel": MessageLookupByLibrary.simpleMessage("Mood"),
    "homeMoodLegend": MessageLookupByLibrary.simpleMessage("1 Rough — 5 Great"),
    "homeMoreTasksNote": m31,
    "homeNearestDeadline": m32,
    "homeNewChip": MessageLookupByLibrary.simpleMessage("New"),
    "homeNoTasksCalm": MessageLookupByLibrary.simpleMessage(
      "Nothing planned yet. Nobody gets judged for a calm day.",
    ),
    "homePlannerButton": MessageLookupByLibrary.simpleMessage("Planner"),
    "homePriorityLearning": MessageLookupByLibrary.simpleMessage(
      "Learning & Knowledge",
    ),
    "homePriorityMentalHealth": MessageLookupByLibrary.simpleMessage(
      "Mental Health",
    ),
    "homeProductivityDisclaimer": MessageLookupByLibrary.simpleMessage(
      "This estimate is experimental and combines your check-in with session trends.",
    ),
    "homeProductivityHeroTitle": MessageLookupByLibrary.simpleMessage(
      "Today\'s productivity estimate",
    ),
    "homeProductivityHigh": MessageLookupByLibrary.simpleMessage(
      "High productivity",
    ),
    "homeProductivityLow": MessageLookupByLibrary.simpleMessage(
      "Low productivity",
    ),
    "homeProductivityMedium": MessageLookupByLibrary.simpleMessage(
      "Moderate productivity",
    ),
    "homeReadyToStudyBubble": MessageLookupByLibrary.simpleMessage(
      "Pick a topic or task and I\'ll track your focus rhythm.",
    ),
    "homeReadyToStudySubtitle": MessageLookupByLibrary.simpleMessage(
      "Zero distractions during your session — Nevo waits until you finish.",
    ),
    "homeReadyToStudyTitle": MessageLookupByLibrary.simpleMessage(
      "Ready to study?",
    ),
    "homeRecBenefitPrefix": MessageLookupByLibrary.simpleMessage("Benefit:"),
    "homeRecEvidencePrefix": MessageLookupByLibrary.simpleMessage(
      "From sessions:",
    ),
    "homeRecHelpful": MessageLookupByLibrary.simpleMessage("Helpful"),
    "homeRecHelpfulFeedback": MessageLookupByLibrary.simpleMessage(
      "Thanks! We\'ll remember this helped.",
    ),
    "homeRecHowPrefix": MessageLookupByLibrary.simpleMessage("How:"),
    "homeRecMyAreas": MessageLookupByLibrary.simpleMessage("My Areas"),
    "homeRecNotSuitable": MessageLookupByLibrary.simpleMessage("Not for me"),
    "homeRecSaveLibrary": MessageLookupByLibrary.simpleMessage(
      "Save to Library",
    ),
    "homeRecSavedFeedback": MessageLookupByLibrary.simpleMessage(
      "Saved to your Library.",
    ),
    "homeRecSkippedFeedback": MessageLookupByLibrary.simpleMessage(
      "Got it, switched to another suggestion.",
    ),
    "homeRecWhyPrefix": MessageLookupByLibrary.simpleMessage("Why:"),
    "homeRecentSessionsTitle": MessageLookupByLibrary.simpleMessage(
      "Recent sessions",
    ),
    "homeSessionDetailsButton": MessageLookupByLibrary.simpleMessage("Details"),
    "homeSessionDisclaimer": MessageLookupByLibrary.simpleMessage(
      "Sessions marked Mock are sample preview entries.",
    ),
    "homeSessionEmptyBubble": MessageLookupByLibrary.simpleMessage(
      "No sessions logged yet today. Your first session starts the log!",
    ),
    "homeSessionMockChip": MessageLookupByLibrary.simpleMessage("Mock"),
    "homeShowButton": MessageLookupByLibrary.simpleMessage("Show"),
    "homeStartCheckInButton": MessageLookupByLibrary.simpleMessage(
      "Start daily check-in",
    ),
    "homeStartFocusButton": MessageLookupByLibrary.simpleMessage(
      "Start Focus Session",
    ),
    "homeStartNewSessionButton": MessageLookupByLibrary.simpleMessage(
      "Start New Session",
    ),
    "homeStreakLabel": m33,
    "homeStudyCollapsedSubtitle": MessageLookupByLibrary.simpleMessage(
      "Productivity estimate, stats, and analytics. Optional for now.",
    ),
    "homeStudySectionTitle": MessageLookupByLibrary.simpleMessage(
      "Study & Productivity",
    ),
    "homeStudyTimeLabel": MessageLookupByLibrary.simpleMessage("Study time"),
    "homeTalkToNevoButton": MessageLookupByLibrary.simpleMessage(
      "Talk to Nevo",
    ),
    "homeTodayOverviewTitle": MessageLookupByLibrary.simpleMessage(
      "What\'s ahead today",
    ),
    "homeTodayRecsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Small actions tailored to your state and recent sessions.",
    ),
    "homeTodayRecsTitle": MessageLookupByLibrary.simpleMessage(
      "Suggested for today",
    ),
    "homeWeeklyChartSubtitle": MessageLookupByLibrary.simpleMessage(
      "In minutes",
    ),
    "homeWeeklyChartTitle": MessageLookupByLibrary.simpleMessage(
      "Your last 7 days",
    ),
    "homeWeeklySessionsLabel": MessageLookupByLibrary.simpleMessage(
      "Weekly sessions",
    ),
    "libraryAddButton": MessageLookupByLibrary.simpleMessage("+ Add"),
    "libraryAddSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Add to Library",
    ),
    "libraryAreaFilterPrefix": m34,
    "libraryAreaLabel": MessageLookupByLibrary.simpleMessage(
      "Life Area (optional)",
    ),
    "libraryClearAreaButton": MessageLookupByLibrary.simpleMessage("All"),
    "libraryDeletedSnackbar": m35,
    "libraryEmptyBubble": MessageLookupByLibrary.simpleMessage(
      "Nothing here with this filter. You can save something new anytime.",
    ),
    "libraryFilterAll": MessageLookupByLibrary.simpleMessage("All"),
    "libraryLinkHint": MessageLookupByLibrary.simpleMessage(
      "https://example.com",
    ),
    "libraryLinkLabel": MessageLookupByLibrary.simpleMessage("Link (optional)"),
    "libraryLinkLaunchError": MessageLookupByLibrary.simpleMessage(
      "Could not open this link on your device",
    ),
    "libraryNoteHint": MessageLookupByLibrary.simpleMessage(
      "Quick note or reason for saving...",
    ),
    "libraryNoteLabel": MessageLookupByLibrary.simpleMessage("Note (optional)"),
    "libraryResetFiltersButton": MessageLookupByLibrary.simpleMessage(
      "Show All",
    ),
    "librarySampleChip": MessageLookupByLibrary.simpleMessage("Sample"),
    "librarySaveButton": MessageLookupByLibrary.simpleMessage("Save"),
    "librarySavedSnackbar": MessageLookupByLibrary.simpleMessage(
      "Saved. No task was added",
    ),
    "libraryStatusDone": MessageLookupByLibrary.simpleMessage("Done"),
    "libraryStatusInProgress": MessageLookupByLibrary.simpleMessage(
      "In Progress",
    ),
    "libraryStatusToExplore": MessageLookupByLibrary.simpleMessage(
      "To Explore",
    ),
    "librarySubtitle": MessageLookupByLibrary.simpleMessage(
      "Save and come back later. Saving never creates a task.",
    ),
    "libraryTagsHint": MessageLookupByLibrary.simpleMessage(
      "focus, python, habits",
    ),
    "libraryTagsLabel": MessageLookupByLibrary.simpleMessage(
      "Tags (comma-separated)",
    ),
    "libraryTitle": MessageLookupByLibrary.simpleMessage("My Library"),
    "libraryTitleHint": MessageLookupByLibrary.simpleMessage(
      "e.g., Atomic Habits",
    ),
    "libraryTitleLabel": MessageLookupByLibrary.simpleMessage("Title"),
    "libraryTitleRequiredError": MessageLookupByLibrary.simpleMessage(
      "Please enter a title",
    ),
    "libraryTypeArticle": MessageLookupByLibrary.simpleMessage("Article"),
    "libraryTypeBook": MessageLookupByLibrary.simpleMessage("Book"),
    "libraryTypeCourse": MessageLookupByLibrary.simpleMessage("Course"),
    "libraryTypeLabel": MessageLookupByLibrary.simpleMessage("Type"),
    "libraryTypeNote": MessageLookupByLibrary.simpleMessage("Note"),
    "libraryTypeTool": MessageLookupByLibrary.simpleMessage("Tool"),
    "libraryTypeVideo": MessageLookupByLibrary.simpleMessage("Video"),
    "libraryUndoAction": MessageLookupByLibrary.simpleMessage("Undo"),
    "nevoActionAddToPlan": MessageLookupByLibrary.simpleMessage("Add to plan"),
    "nevoActionChoosePriorities": MessageLookupByLibrary.simpleMessage(
      "Choose priorities",
    ),
    "nevoActionSaveLibrary": MessageLookupByLibrary.simpleMessage(
      "Save to Library",
    ),
    "nevoActivePrioritiesPrefix": m36,
    "nevoAssumptionsPrefix": m37,
    "nevoCancelButton": MessageLookupByLibrary.simpleMessage("Cancel"),
    "nevoDateToday": MessageLookupByLibrary.simpleMessage("Today"),
    "nevoDateTomorrow": MessageLookupByLibrary.simpleMessage("Tomorrow"),
    "nevoDateUnscheduled": MessageLookupByLibrary.simpleMessage("No date"),
    "nevoDisclaimer": MessageLookupByLibrary.simpleMessage(
      "Planner commands use rule-based NLU and always wait for your approval. Chat isn\'t saved, and Nevo is a reflection companion, not a therapist.",
    ),
    "nevoEditProposalButton": MessageLookupByLibrary.simpleMessage("Edit"),
    "nevoEmptyGreeting": MessageLookupByLibrary.simpleMessage(
      "I\'m here. Want to talk or organize your day?",
    ),
    "nevoExecuteButton": MessageLookupByLibrary.simpleMessage("Execute"),
    "nevoExecutedSnackbar": MessageLookupByLibrary.simpleMessage(
      "Executed with your approval",
    ),
    "nevoFieldActivity": MessageLookupByLibrary.simpleMessage("Activity"),
    "nevoFieldArea": MessageLookupByLibrary.simpleMessage("Life area"),
    "nevoFieldCurrentPriorities": MessageLookupByLibrary.simpleMessage(
      "Current priorities",
    ),
    "nevoFieldDate": MessageLookupByLibrary.simpleMessage("Date"),
    "nevoFieldDuration": MessageLookupByLibrary.simpleMessage("Duration (min)"),
    "nevoFieldEndTime": MessageLookupByLibrary.simpleMessage("End"),
    "nevoFieldImportant": MessageLookupByLibrary.simpleMessage("Important"),
    "nevoFieldStartTime": MessageLookupByLibrary.simpleMessage("Start"),
    "nevoFieldTarget": MessageLookupByLibrary.simpleMessage("Target activity"),
    "nevoFieldWillReplace": MessageLookupByLibrary.simpleMessage(
      "Will replace",
    ),
    "nevoFooterApprovalNote": MessageLookupByLibrary.simpleMessage(
      "Nothing changes until you confirm.",
    ),
    "nevoGroupPlannerLabel": MessageLookupByLibrary.simpleMessage(
      "Planner (natural commands)",
    ),
    "nevoGroupResourcesLabel": MessageLookupByLibrary.simpleMessage(
      "Resources",
    ),
    "nevoGroupTalkLabel": MessageLookupByLibrary.simpleMessage("Talk & Listen"),
    "nevoHideEditButton": MessageLookupByLibrary.simpleMessage("Done"),
    "nevoInfoSheetTitle": MessageLookupByLibrary.simpleMessage("About Nevo"),
    "nevoInputHint": MessageLookupByLibrary.simpleMessage(
      "Write your message or a planner command...",
    ),
    "nevoMissingAmPmLabel": MessageLookupByLibrary.simpleMessage(
      "Morning or evening?",
    ),
    "nevoMissingDateLabel": MessageLookupByLibrary.simpleMessage("Pick a day:"),
    "nevoMissingTaskLabel": MessageLookupByLibrary.simpleMessage(
      "Which activity did you mean?",
    ),
    "nevoModeAuto": MessageLookupByLibrary.simpleMessage("Auto"),
    "nevoModeGuide": MessageLookupByLibrary.simpleMessage("Guide"),
    "nevoModeListen": MessageLookupByLibrary.simpleMessage("Just listen"),
    "nevoModeOrganize": MessageLookupByLibrary.simpleMessage("Organize"),
    "nevoModePrefix": m38,
    "nevoModeReflect": MessageLookupByLibrary.simpleMessage("Reflect"),
    "nevoModeResources": MessageLookupByLibrary.simpleMessage("Resources"),
    "nevoModeSheetTitle": MessageLookupByLibrary.simpleMessage("Nevo Mode"),
    "nevoNluBadge": MessageLookupByLibrary.simpleMessage("Rule NLU"),
    "nevoPromptAtomicHabits": MessageLookupByLibrary.simpleMessage(
      "Explain Atomic Habits",
    ),
    "nevoPromptFridayStudy": MessageLookupByLibrary.simpleMessage(
      "I want to study Friday from 5 to 7",
    ),
    "nevoPromptLighten": MessageLookupByLibrary.simpleMessage(
      "Lighten the plan",
    ),
    "nevoPromptLost": MessageLookupByLibrary.simpleMessage("I feel a bit lost"),
    "nevoPromptOrganize": MessageLookupByLibrary.simpleMessage(
      "Organize my day",
    ),
    "nevoPromptVent": MessageLookupByLibrary.simpleMessage(
      "I just want to vent",
    ),
    "nevoProposalAddTitle": MessageLookupByLibrary.simpleMessage(
      "Add activity to Planner",
    ),
    "nevoProposalAreaTitle": MessageLookupByLibrary.simpleMessage(
      "Update your priorities",
    ),
    "nevoProposalDelTitle": MessageLookupByLibrary.simpleMessage(
      "Remove activity from plan",
    ),
    "nevoProposalLightTitle": MessageLookupByLibrary.simpleMessage(
      "Lighten today\'s plan",
    ),
    "nevoProposalMoveTitle": MessageLookupByLibrary.simpleMessage(
      "Reschedule activity",
    ),
    "nevoProposalOrgTitle": MessageLookupByLibrary.simpleMessage(
      "Organize today\'s plan",
    ),
    "nevoProposalPrioTitle": MessageLookupByLibrary.simpleMessage(
      "Mark activity important",
    ),
    "nevoReplacePriorityLabel": MessageLookupByLibrary.simpleMessage(
      "Limit (2) reached — pick one to replace:",
    ),
    "nevoResetChatButton": MessageLookupByLibrary.simpleMessage("Start over"),
    "nevoRuleBadge": MessageLookupByLibrary.simpleMessage(
      "Rule-based sim, not AI",
    ),
    "nevoSavedLibrarySnackbar": MessageLookupByLibrary.simpleMessage(
      "Saved to your Library",
    ),
    "nevoSendButton": MessageLookupByLibrary.simpleMessage("Send"),
    "nevoStatusCancelled": MessageLookupByLibrary.simpleMessage("Cancelled"),
    "nevoStatusExecuted": MessageLookupByLibrary.simpleMessage("Executed"),
    "nevoStatusPending": MessageLookupByLibrary.simpleMessage("Needs approval"),
    "nevoSubtitle": MessageLookupByLibrary.simpleMessage(
      "Write freely — I listen first.",
    ),
    "nevoTimeAm": MessageLookupByLibrary.simpleMessage("AM"),
    "nevoTimePm": MessageLookupByLibrary.simpleMessage("PM"),
    "nevoTitle": MessageLookupByLibrary.simpleMessage("Nevo"),
    "nevoWelcomeMessage": MessageLookupByLibrary.simpleMessage(
      "I\'m here. Want to talk, reflect together, or organize your day?",
    ),
    "onboardingAreasFinishButton": MessageLookupByLibrary.simpleMessage(
      "Continue & Create Account",
    ),
    "onboardingAreasFooterNote": MessageLookupByLibrary.simpleMessage(
      "Your choices are saved to your account only after registering.",
    ),
    "onboardingAreasSubtitle": MessageLookupByLibrary.simpleMessage(
      "Pick one or more areas (optional), then choose up to 2 priorities. You can change them later.",
    ),
    "onboardingAreasTitle": MessageLookupByLibrary.simpleMessage(
      "What matters to you right now?",
    ),
    "onboardingHaveAccount": MessageLookupByLibrary.simpleMessage(
      "I have an account",
    ),
    "onboardingHaveAccountMessage": MessageLookupByLibrary.simpleMessage(
      "Sign in will be available soon.",
    ),
    "onboardingIntroButton": MessageLookupByLibrary.simpleMessage(
      "Let me introduce myself",
    ),
    "onboardingIntroSubtitle": MessageLookupByLibrary.simpleMessage(
      "I\'m Nivo. I just woke up and don\'t remember everything yet.",
    ),
    "onboardingIntroTitle": MessageLookupByLibrary.simpleMessage(
      "Wait... who are you?",
    ),
    "onboardingPrioritiesLabel": MessageLookupByLibrary.simpleMessage(
      "Top Priorities (up to 2)",
    ),
    "onboardingPrioritiesMaxLimit": MessageLookupByLibrary.simpleMessage(
      "Up to 2 priorities only",
    ),
    "onboardingStartedMessage": MessageLookupByLibrary.simpleMessage(
      "Nivo is ready to get started!",
    ),
    "onboardingStoryButton": MessageLookupByLibrary.simpleMessage("Continue"),
    "onboardingStoryParagraph1": MessageLookupByLibrary.simpleMessage(
      "I was part of a project aimed at predicting people\'s performance and understanding what affects their focus.",
    ),
    "onboardingStoryParagraph2": MessageLookupByLibrary.simpleMessage(
      "But my predictions weren\'t always accurate, especially when someone achieved better than I expected. From there, I began to understand that numbers alone aren\'t enough to understand a human.",
    ),
    "onboardingStoryParagraph3": MessageLookupByLibrary.simpleMessage(
      "And there are things from the past I still don\'t remember... we\'ll discover them together gradually. Everyone gets their own Nivo.",
    ),
    "onboardingStoryTitle": MessageLookupByLibrary.simpleMessage(
      "My story in short",
    ),
    "onboardingWelcomeStartButton": MessageLookupByLibrary.simpleMessage(
      "Let\'s Start",
    ),
    "onboardingWelcomeSubtitle": MessageLookupByLibrary.simpleMessage(
      "I\'m Nevo, your companion to understand yourself and pick your next step without overwhelm.",
    ),
    "onboardingWelcomeTitle": MessageLookupByLibrary.simpleMessage(
      "Welcome to NVIO",
    ),
    "onboardingWorkContinueButton": MessageLookupByLibrary.simpleMessage(
      "Continue",
    ),
    "onboardingWorkDemoNote": MessageLookupByLibrary.simpleMessage(
      "Demo preview: my replies use simple rule-based logic rather than live AI.",
    ),
    "onboardingWorkParagraph1": MessageLookupByLibrary.simpleMessage(
      "I listen first, and I don\'t turn everything you say into tasks.",
    ),
    "onboardingWorkParagraph2": MessageLookupByLibrary.simpleMessage(
      "Log your state whenever you like, and I\'ll suggest sparingly with a clear reason.",
    ),
    "onboardingWorkParagraph3": MessageLookupByLibrary.simpleMessage(
      "You decide, and I\'ll recommend tools or books outside the app if they fit better.",
    ),
    "onboardingWorkTitle": MessageLookupByLibrary.simpleMessage(
      "How we work together",
    ),
    "onboardingWorkflowButton": MessageLookupByLibrary.simpleMessage(
      "Let\'s start",
    ),
    "onboardingWorkflowStep1": MessageLookupByLibrary.simpleMessage(
      "1. Tell me how you feel, and I\'ll give you an estimate",
    ),
    "onboardingWorkflowStep1Badge": MessageLookupByLibrary.simpleMessage(
      "Experimental",
    ),
    "onboardingWorkflowStep2": MessageLookupByLibrary.simpleMessage(
      "2. You focus, and I stay quiet with zero interruptions.",
    ),
    "onboardingWorkflowStep3": MessageLookupByLibrary.simpleMessage(
      "3. After the session, we compare my prediction with your real result.",
    ),
    "onboardingWorkflowTitle": MessageLookupByLibrary.simpleMessage(
      "What will we do together?",
    ),
    "plannerAddButton": MessageLookupByLibrary.simpleMessage("+ Add"),
    "plannerAnalyticsButton": MessageLookupByLibrary.simpleMessage("Analytics"),
    "plannerCapacityOkChip": MessageLookupByLibrary.simpleMessage(
      "Within limit",
    ),
    "plannerCapacityOverChip": MessageLookupByLibrary.simpleMessage(
      "Over limit",
    ),
    "plannerCapacityProgress": m39,
    "plannerCapacityTitle": MessageLookupByLibrary.simpleMessage(
      "Your Time Today",
    ),
    "plannerCompletedChip": MessageLookupByLibrary.simpleMessage("Done"),
    "plannerCompletedSessionMeta": m40,
    "plannerCompletedSessionTitle": m41,
    "plannerDeadlineAddedSnackbar": MessageLookupByLibrary.simpleMessage(
      "Deadline added",
    ),
    "plannerDeadlineDateLabel": MessageLookupByLibrary.simpleMessage("Date"),
    "plannerDeadlineDaysLeft": m42,
    "plannerDeadlineOverdue": m43,
    "plannerDeadlineSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Add Important Deadline",
    ),
    "plannerDeadlineSubmit": MessageLookupByLibrary.simpleMessage(
      "Add Deadline",
    ),
    "plannerDeadlineTitleError": MessageLookupByLibrary.simpleMessage(
      "Please enter a deadline title",
    ),
    "plannerDeadlineTitleHint": MessageLookupByLibrary.simpleMessage(
      "Exam, submission...",
    ),
    "plannerDeadlineTitleLabel": MessageLookupByLibrary.simpleMessage("Title"),
    "plannerDeadlineToday": MessageLookupByLibrary.simpleMessage("Today!"),
    "plannerDeadlineTomorrow": MessageLookupByLibrary.simpleMessage("Tomorrow"),
    "plannerDeadlinesAddButton": MessageLookupByLibrary.simpleMessage(
      "Add Deadline",
    ),
    "plannerDeadlinesEmpty": MessageLookupByLibrary.simpleMessage(
      "No deadlines yet. Add an exam or submission if you have one.",
    ),
    "plannerEmptyAddButton": MessageLookupByLibrary.simpleMessage(
      "Add a small step",
    ),
    "plannerEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Empty. And that\'s a valid choice.",
    ),
    "plannerHistoryButton": MessageLookupByLibrary.simpleMessage("History"),
    "plannerHourUnit": m44,
    "plannerLightenAcceptButton": MessageLookupByLibrary.simpleMessage(
      "Lighten Plan",
    ),
    "plannerLightenBubble": MessageLookupByLibrary.simpleMessage(
      "Energy is low and stress is high. I suggest lightening your plan to priorities only. Sound good?",
    ),
    "plannerLightenDismissButton": MessageLookupByLibrary.simpleMessage(
      "Keep as is",
    ),
    "plannerLightenedSnackbar": MessageLookupByLibrary.simpleMessage(
      "Plan lightened",
    ),
    "plannerNoPrioritiesLink": MessageLookupByLibrary.simpleMessage(
      "Not picked yet (from My Growth)",
    ),
    "plannerOverCapacityNote": MessageLookupByLibrary.simpleMessage(
      "Your plan exceeds today\'s capacity. Remove an item or increase hours.",
    ),
    "plannerSheetActivityError": MessageLookupByLibrary.simpleMessage(
      "Please enter an activity name",
    ),
    "plannerSheetActivityHint": MessageLookupByLibrary.simpleMessage(
      "e.g., Review Chapter 1",
    ),
    "plannerSheetActivityLabel": MessageLookupByLibrary.simpleMessage(
      "Activity",
    ),
    "plannerSheetAddSubmit": MessageLookupByLibrary.simpleMessage("Add"),
    "plannerSheetAddedSuggestionSnackbar": MessageLookupByLibrary.simpleMessage(
      "Added to your plan with your approval",
    ),
    "plannerSheetDateLabel": MessageLookupByLibrary.simpleMessage(
      "Date (optional)",
    ),
    "plannerSheetMinutesLabel": MessageLookupByLibrary.simpleMessage(
      "Minutes (5 to 240)",
    ),
    "plannerSheetQuickAdd": MessageLookupByLibrary.simpleMessage("+ Add"),
    "plannerSheetSuggestionsTitle": MessageLookupByLibrary.simpleMessage(
      "Quick ideas from your areas (optional)",
    ),
    "plannerSheetTodayDefault": MessageLookupByLibrary.simpleMessage(
      "Today (default)",
    ),
    "plannerSheetWriteOwnTitle": MessageLookupByLibrary.simpleMessage(
      "Or write your own",
    ),
    "plannerStartSessionButton": MessageLookupByLibrary.simpleMessage(
      "Start Session",
    ),
    "plannerStudyCardNote": MessageLookupByLibrary.simpleMessage(
      "Completed focus sessions appear here in your Plan and on Home.",
    ),
    "plannerStudyCardTitle": MessageLookupByLibrary.simpleMessage(
      "Study Sessions",
    ),
    "plannerSubtitle": MessageLookupByLibrary.simpleMessage(
      "A realistic plan, not a crowded schedule.",
    ),
    "plannerTabDeadlines": MessageLookupByLibrary.simpleMessage("Deadlines"),
    "plannerTabMyPlan": MessageLookupByLibrary.simpleMessage("My Plan"),
    "plannerTalkToNevo": MessageLookupByLibrary.simpleMessage("Ask Nevo"),
    "plannerTaskCheckHint": MessageLookupByLibrary.simpleMessage("Done?"),
    "plannerTaskDoneLabel": MessageLookupByLibrary.simpleMessage("Done"),
    "plannerTaskDuePrefix": m45,
    "plannerTaskImportant": MessageLookupByLibrary.simpleMessage("⭐ Important"),
    "plannerTaskOverdue": MessageLookupByLibrary.simpleMessage("Overdue"),
    "plannerTaskPersonal": MessageLookupByLibrary.simpleMessage("Personal"),
    "plannerTaskRemoveTooltip": MessageLookupByLibrary.simpleMessage("Remove"),
    "plannerTitle": MessageLookupByLibrary.simpleMessage("Planner"),
    "plannerTodayTitle": MessageLookupByLibrary.simpleMessage("Today\'s Plan"),
    "plannerUpcomingTitle": MessageLookupByLibrary.simpleMessage(
      "Upcoming Days",
    ),
    "profileAccountTitle": MessageLookupByLibrary.simpleMessage(
      "Account & Data",
    ),
    "profileAppVersion": MessageLookupByLibrary.simpleMessage("NVIO v1.0.0"),
    "profileAppearanceSubtitle": MessageLookupByLibrary.simpleMessage(
      "Choose the visual mode that fits your focus.",
    ),
    "profileAppearanceTitle": MessageLookupByLibrary.simpleMessage(
      "Appearance",
    ),
    "profileDailyReminderSubtitle": MessageLookupByLibrary.simpleMessage(
      "Gentle morning nudge before studying.",
    ),
    "profileDailyReminderTitle": MessageLookupByLibrary.simpleMessage(
      "Daily Check-in Reminder",
    ),
    "profileDefaultEmail": MessageLookupByLibrary.simpleMessage(
      "ahmed.focus@nivo.app",
    ),
    "profileEditButton": MessageLookupByLibrary.simpleMessage("Edit Profile"),
    "profileEditNameHint": MessageLookupByLibrary.simpleMessage(
      "Enter your name",
    ),
    "profileEditNameLabel": MessageLookupByLibrary.simpleMessage(
      "Display Name",
    ),
    "profileEditSaveButton": MessageLookupByLibrary.simpleMessage(
      "Save Changes",
    ),
    "profileEditSheetSubtitle": MessageLookupByLibrary.simpleMessage(
      "This name appears in your daily Nivo greeting.",
    ),
    "profileEditSheetTitle": MessageLookupByLibrary.simpleMessage("Edit Name"),
    "profileEditUpdatedSnackbar": MessageLookupByLibrary.simpleMessage(
      "Profile name updated",
    ),
    "profileLangArabic": MessageLookupByLibrary.simpleMessage("العربية (AR)"),
    "profileLangEnglish": MessageLookupByLibrary.simpleMessage("English (EN)"),
    "profileLangUpdatedSnackbar": MessageLookupByLibrary.simpleMessage(
      "Language switched to English",
    ),
    "profileLanguageSubtitle": MessageLookupByLibrary.simpleMessage(
      "Updates app language and RTL/LTR layout live.",
    ),
    "profileLanguageTitle": MessageLookupByLibrary.simpleMessage("Language"),
    "profileLogoutButton": MessageLookupByLibrary.simpleMessage("Logout"),
    "profilePreferencesTitle": MessageLookupByLibrary.simpleMessage(
      "App Preferences",
    ),
    "profilePrioritiesRowSubtitle": MessageLookupByLibrary.simpleMessage(
      "Manage your focus and personal growth areas.",
    ),
    "profilePrioritiesRowTitle": MessageLookupByLibrary.simpleMessage(
      "My Priorities & Areas",
    ),
    "profileReduceAnimationsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Minimize motion and spring transitions.",
    ),
    "profileReduceAnimationsTitle": MessageLookupByLibrary.simpleMessage(
      "Reduce Animations",
    ),
    "profileResetDemoSubtitle": MessageLookupByLibrary.simpleMessage(
      "Restore Home dashboard preview defaults.",
    ),
    "profileResetDemoTitle": MessageLookupByLibrary.simpleMessage(
      "Reset Demo Data",
    ),
    "profileStatPriorities": m46,
    "profileStatSessions": m47,
    "profileStatStreak": m48,
    "profileThemeDark": MessageLookupByLibrary.simpleMessage("Dark"),
    "profileThemeLight": MessageLookupByLibrary.simpleMessage("Light"),
    "profileTitle": MessageLookupByLibrary.simpleMessage("Profile & Settings"),
    "recsActionDone": MessageLookupByLibrary.simpleMessage("Tried It"),
    "recsActionLike": MessageLookupByLibrary.simpleMessage("Like"),
    "recsActionSave": MessageLookupByLibrary.simpleMessage("Save"),
    "recsActionSkip": MessageLookupByLibrary.simpleMessage("Not Interested"),
    "recsCurrentNeedsTitle": MessageLookupByLibrary.simpleMessage(
      "Current Needs",
    ),
    "recsDataGoodChip": MessageLookupByLibrary.simpleMessage("Solid Data"),
    "recsDataNoSessionsChip": MessageLookupByLibrary.simpleMessage(
      "No Sessions Yet",
    ),
    "recsDataStarterChip": MessageLookupByLibrary.simpleMessage("Starter"),
    "recsDetailsToggle": MessageLookupByLibrary.simpleMessage(
      "Profile Details",
    ),
    "recsDurationMinuteLabel": m49,
    "recsEmptyResetHint": MessageLookupByLibrary.simpleMessage(
      "You can undo items anytime from your interactions list or switch filters.",
    ),
    "recsEmptyTitle": MessageLookupByLibrary.simpleMessage(
      "You\'ve reviewed everything in this category.",
    ),
    "recsFilterAll": MessageLookupByLibrary.simpleMessage("All"),
    "recsFilterEducational": MessageLookupByLibrary.simpleMessage("Content"),
    "recsFilterGrowth": MessageLookupByLibrary.simpleMessage("From My Growth"),
    "recsFilterPersonalAction": MessageLookupByLibrary.simpleMessage(
      "Personal Actions",
    ),
    "recsFilterStudyMethod": MessageLookupByLibrary.simpleMessage(
      "Study Methods",
    ),
    "recsFooterAnalytics": MessageLookupByLibrary.simpleMessage(
      "Personal Analytics",
    ),
    "recsFooterGrowth": MessageLookupByLibrary.simpleMessage("My Growth"),
    "recsFormatArticle": MessageLookupByLibrary.simpleMessage("Article"),
    "recsFormatCourse": MessageLookupByLibrary.simpleMessage("Course"),
    "recsFormatExercise": MessageLookupByLibrary.simpleMessage("Exercise"),
    "recsFormatGuide": MessageLookupByLibrary.simpleMessage("Guide"),
    "recsFormatVideo": MessageLookupByLibrary.simpleMessage("Video"),
    "recsHowBody": MessageLookupByLibrary.simpleMessage(
      "Recommendations match locally against your session patterns, daily check-in, and chosen interests — zero external tracking.\n• Personal Actions reduce friction and stress.\n• Study Methods tune focus.\n• Educational Content pairs with your topics and level.",
    ),
    "recsHowTitle": MessageLookupByLibrary.simpleMessage("How matching works"),
    "recsInteractedPill": m50,
    "recsInteractedSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Interaction History",
    ),
    "recsInterestsLevelLabel": MessageLookupByLibrary.simpleMessage(
      "General Level (optional)",
    ),
    "recsInterestsPill": MessageLookupByLibrary.simpleMessage("Interests"),
    "recsInterestsSheetTitle": MessageLookupByLibrary.simpleMessage(
      "Interests & Level",
    ),
    "recsInterestsTopicsLabel": MessageLookupByLibrary.simpleMessage(
      "Pick topics you care about",
    ),
    "recsLevelAdvanced": MessageLookupByLibrary.simpleMessage("Advanced"),
    "recsLevelBeginner": MessageLookupByLibrary.simpleMessage("Beginner"),
    "recsLevelIntermediate": MessageLookupByLibrary.simpleMessage(
      "Intermediate",
    ),
    "recsMatchBadge": m51,
    "recsReactionSnackbarDone": MessageLookupByLibrary.simpleMessage(
      "Nice! Marked as tried",
    ),
    "recsReactionSnackbarLiked": MessageLookupByLibrary.simpleMessage(
      "Marked as liked",
    ),
    "recsReactionSnackbarSaved": MessageLookupByLibrary.simpleMessage(
      "Saved to your library",
    ),
    "recsReactionSnackbarSkipped": MessageLookupByLibrary.simpleMessage(
      "Removed from suggestions",
    ),
    "recsResetAllButton": MessageLookupByLibrary.simpleMessage("Reset All"),
    "recsShowMoreButton": m52,
    "recsStartCheckInCta": MessageLookupByLibrary.simpleMessage(
      "Start Check-in",
    ),
    "recsTitle": MessageLookupByLibrary.simpleMessage("Recommendations"),
    "recsTodayEstimateLabel": MessageLookupByLibrary.simpleMessage(
      "Today\'s Estimate",
    ),
    "recsTopInterestsTitle": MessageLookupByLibrary.simpleMessage(
      "Top Interests",
    ),
    "recsWhyBoxTitle": MessageLookupByLibrary.simpleMessage(
      "Why was this suggested?",
    ),
    "shellCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "shellDemoResetDone": MessageLookupByLibrary.simpleMessage(
      "Demo state has been reset.",
    ),
    "shellLogoutConfirm": MessageLookupByLibrary.simpleMessage("Sign out"),
    "shellLogoutDescription": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to sign out of your account?",
    ),
    "shellLogoutTitle": MessageLookupByLibrary.simpleMessage("Sign out?"),
    "shellLogoutTooltip": MessageLookupByLibrary.simpleMessage("Logout"),
    "shellResetDemoConfirm": MessageLookupByLibrary.simpleMessage("Reset"),
    "shellResetDemoDescription": MessageLookupByLibrary.simpleMessage(
      "All Home dashboard demo interactions will be restored to defaults.",
    ),
    "shellResetDemoTitle": MessageLookupByLibrary.simpleMessage(
      "Reset demo data?",
    ),
    "shellResetDemoTooltip": MessageLookupByLibrary.simpleMessage("Reset Demo"),
    "shellTabComingSoon": MessageLookupByLibrary.simpleMessage(
      "Coming soon to Nivo",
    ),
    "shellTabComingSoonSubtitle": m53,
    "shellTabGrowth": MessageLookupByLibrary.simpleMessage("My Growth"),
    "shellTabHome": MessageLookupByLibrary.simpleMessage("Home"),
    "shellTabLibrary": MessageLookupByLibrary.simpleMessage("Library"),
    "shellTabNevo": MessageLookupByLibrary.simpleMessage("Nevo"),
    "shellTabPlanner": MessageLookupByLibrary.simpleMessage("Planner"),
    "shellTabProfile": MessageLookupByLibrary.simpleMessage("Profile"),
  };
}
