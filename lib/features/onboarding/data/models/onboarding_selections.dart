/// Selected life areas and priorities forwarded from Onboarding to
/// account registration so Firestore persists them on initial signup.
class OnboardingSelections {
  const OnboardingSelections({
    required this.activeAreas,
    required this.priorities,
  });

  static const OnboardingSelections defaults = OnboardingSelections(
    activeAreas: ['well', 'learn'],
    priorities: ['learn'],
  );

  final List<String> activeAreas;
  final List<String> priorities;
}
