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

  static String m0(name) => "Welcome back, ${name}! Signed in successfully.";

  static String m1(hours) => "${hours}h";

  static String m2(duration) => "Actual time: ${duration}";

  static String m3(actual, planned) => "Actual: ${actual} of ${planned}";

  static String m4(score) => "Experimental ${score}/100";

  static String m5(count) => "${count}m";

  static String m6(count) => "${count}s";

  static String m7(goal) => "Clear goal: ${goal}";

  static String m8(remaining, current, target) =>
      "Complete ${remaining} more sessions to unlock your focus patterns (${current} of ${target}).";

  static String m9(count) => "${count} focus sessions completed today";

  static String m10(minutes) => "${minutes}m";

  static String m11(avg) => "${avg} / 5";

  static String m12(done, total) => "${done} of ${total}";

  static String m13(name) => "Hi, ${name}";

  static String m14(hours, minutes) => "${hours}h ${minutes}m";

  static String m15(hours) => "Phone yest. ${hours}h";

  static String m16(hours) => "Sleep ${hours}h";

  static String m17(level) => "Stress ${level}/5";

  static String m18(hours) => "Planned ${hours}h";

  static String m19(count) =>
      "And ${count} more in Planner. Not all of them are mandatory.";

  static String m20(title, days) =>
      "Nearest deadline: ${title} (${days}d left)";

  static String m21(days) => "${days}-day study streak";

  static String m22(priorities) => "Your priorities: ${priorities}.";

  static String m23(text) => "Assumptions: ${text}";

  static String m24(mode) => "Mode: ${mode}";

  static String m25(count) => "${count} priorities";

  static String m26(count) => "${count} sessions";

  static String m27(days) => "${days}d streak";

  static String m28(tab) => "The ${tab} screen is currently being prepared.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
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
    "authLoginSuccessMessage": m0,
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
    "checkInBubbleHighStress": MessageLookupByLibrary.simpleMessage(
      "Stress feels high — start with an easy win to build momentum.",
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
    "checkInHoursUnit": m1,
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
    "focusAbandonDurationLabel": m2,
    "focusAbandonNote": MessageLookupByLibrary.simpleMessage(
      "Logging stopped sessions helps Nevo learn what interrupts your focus without judgment.",
    ),
    "focusAbandonTitle": MessageLookupByLibrary.simpleMessage(
      "Session Stopped",
    ),
    "focusAbandonedChip": MessageLookupByLibrary.simpleMessage("Abandoned"),
    "focusActualVsPlanned": m3,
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
    "focusEstimateChip": m4,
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
    "focusMinutesShort": m5,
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
    "focusSecondsShort": m6,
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
    "focusSetupBubbleWithGoal": m7,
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
    "homeAllHistoryButton": MessageLookupByLibrary.simpleMessage(
      "Full history",
    ),
    "homeAllRecsButton": MessageLookupByLibrary.simpleMessage(
      "All recommendations",
    ),
    "homeAnalyticsLockedText": m8,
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
      "Answer 4 quick questions about sleep, stress, and today\'s plan for an experimental estimate.",
    ),
    "homeCompletedSessionsToday": m9,
    "homeDefaultUserName": MessageLookupByLibrary.simpleMessage("Ahmed"),
    "homeDemoChip": MessageLookupByLibrary.simpleMessage("Demo"),
    "homeDurationMinutes": m10,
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
    "homeFocusRatio": m11,
    "homeGoalsAchievedLabel": MessageLookupByLibrary.simpleMessage(
      "Goals achieved",
    ),
    "homeGoalsRatio": m12,
    "homeGreeting": m13,
    "homeHideButton": MessageLookupByLibrary.simpleMessage("Hide"),
    "homeHoursMinutes": m14,
    "homeMentalLoadLabel": MessageLookupByLibrary.simpleMessage("Mental Load"),
    "homeMentalLoadLegend": MessageLookupByLibrary.simpleMessage(
      "1 Light — 5 Overloaded",
    ),
    "homeMentalLoadToggle": MessageLookupByLibrary.simpleMessage(
      "Add: Mental Load (optional)",
    ),
    "homeMetricPhone": m15,
    "homeMetricSleep": m16,
    "homeMetricStress": m17,
    "homeMetricStudy": m18,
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
    "homeMoreTasksNote": m19,
    "homeNearestDeadline": m20,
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
    "homeStreakLabel": m21,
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
    "nevoActionAddToPlan": MessageLookupByLibrary.simpleMessage("Add to plan"),
    "nevoActionChoosePriorities": MessageLookupByLibrary.simpleMessage(
      "Choose priorities",
    ),
    "nevoActionSaveLibrary": MessageLookupByLibrary.simpleMessage(
      "Save to Library",
    ),
    "nevoActivePrioritiesPrefix": m22,
    "nevoAssumptionsPrefix": m23,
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
    "nevoModePrefix": m24,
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
    "profileStatPriorities": m25,
    "profileStatSessions": m26,
    "profileStatStreak": m27,
    "profileThemeDark": MessageLookupByLibrary.simpleMessage("Dark"),
    "profileThemeLight": MessageLookupByLibrary.simpleMessage("Light"),
    "profileTitle": MessageLookupByLibrary.simpleMessage("Profile & Settings"),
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
    "shellTabComingSoonSubtitle": m28,
    "shellTabGrowth": MessageLookupByLibrary.simpleMessage("My Growth"),
    "shellTabHome": MessageLookupByLibrary.simpleMessage("Home"),
    "shellTabLibrary": MessageLookupByLibrary.simpleMessage("Library"),
    "shellTabNevo": MessageLookupByLibrary.simpleMessage("Nevo"),
    "shellTabPlanner": MessageLookupByLibrary.simpleMessage("Planner"),
    "shellTabProfile": MessageLookupByLibrary.simpleMessage("Profile"),
  };
}
