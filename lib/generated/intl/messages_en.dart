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

  static String m2(remaining, current, target) =>
      "Complete ${remaining} more sessions to unlock your focus patterns (${current} of ${target}).";

  static String m3(count) => "${count} focus sessions completed today";

  static String m4(minutes) => "${minutes}m";

  static String m5(avg) => "${avg} / 5";

  static String m6(done, total) => "${done} of ${total}";

  static String m7(name) => "Hi, ${name}";

  static String m8(hours, minutes) => "${hours}h ${minutes}m";

  static String m9(hours) => "Phone yest. ${hours}h";

  static String m10(hours) => "Sleep ${hours}h";

  static String m11(level) => "Stress ${level}/5";

  static String m12(hours) => "Planned ${hours}h";

  static String m13(count) =>
      "And ${count} more in Planner. Not all of them are mandatory.";

  static String m14(title, days) =>
      "Nearest deadline: ${title} (${days}d left)";

  static String m15(days) => "${days}-day study streak";

  static String m16(tab) => "The ${tab} screen is currently being prepared.";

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
    "homeAllHistoryButton": MessageLookupByLibrary.simpleMessage(
      "Full history",
    ),
    "homeAllRecsButton": MessageLookupByLibrary.simpleMessage(
      "All recommendations",
    ),
    "homeAnalyticsLockedText": m2,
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
    "homeCompletedSessionsToday": m3,
    "homeDefaultUserName": MessageLookupByLibrary.simpleMessage("Ahmed"),
    "homeDemoChip": MessageLookupByLibrary.simpleMessage("Demo"),
    "homeDurationMinutes": m4,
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
    "homeFocusRatio": m5,
    "homeGoalsAchievedLabel": MessageLookupByLibrary.simpleMessage(
      "Goals achieved",
    ),
    "homeGoalsRatio": m6,
    "homeGreeting": m7,
    "homeHideButton": MessageLookupByLibrary.simpleMessage("Hide"),
    "homeHoursMinutes": m8,
    "homeMentalLoadLabel": MessageLookupByLibrary.simpleMessage("Mental Load"),
    "homeMentalLoadLegend": MessageLookupByLibrary.simpleMessage(
      "1 Light — 5 Overloaded",
    ),
    "homeMentalLoadToggle": MessageLookupByLibrary.simpleMessage(
      "Add: Mental Load (optional)",
    ),
    "homeMetricPhone": m9,
    "homeMetricSleep": m10,
    "homeMetricStress": m11,
    "homeMetricStudy": m12,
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
    "homeMoreTasksNote": m13,
    "homeNearestDeadline": m14,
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
    "homeStreakLabel": m15,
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
    "shellTabComingSoonSubtitle": m16,
    "shellTabGrowth": MessageLookupByLibrary.simpleMessage("My Growth"),
    "shellTabHome": MessageLookupByLibrary.simpleMessage("Home"),
    "shellTabLibrary": MessageLookupByLibrary.simpleMessage("Library"),
    "shellTabNevo": MessageLookupByLibrary.simpleMessage("Nevo"),
    "shellTabPlanner": MessageLookupByLibrary.simpleMessage("Planner"),
  };
}
