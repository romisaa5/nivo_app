import 'package:nivo/features/growth/data/models/life_area_model.dart';

/// Immutable UI state for the 3-step [OnboardingView] flow.
class OnboardingState {
  const OnboardingState({
    this.currentStep = 0,
    this.selectedAreas = const {},
    this.selectedPriorities = const [],
  });

  final int currentStep;
  final Set<LifeAreaId> selectedAreas;
  final List<LifeAreaId> selectedPriorities;

  /// Selected areas preserving canonical [LifeAreaId] order.
  List<LifeAreaId> get orderedSelectedAreas =>
      LifeAreaId.values.where(selectedAreas.contains).toList();

  OnboardingState copyWith({
    int? currentStep,
    Set<LifeAreaId>? selectedAreas,
    List<LifeAreaId>? selectedPriorities,
  }) {
    return OnboardingState(
      currentStep: currentStep ?? this.currentStep,
      selectedAreas: selectedAreas ?? this.selectedAreas,
      selectedPriorities: selectedPriorities ?? this.selectedPriorities,
    );
  }
}
