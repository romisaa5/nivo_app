import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/onboarding/data/models/onboarding_selections.dart';
import 'package:nivo/features/onboarding/presentation/cubit/onboarding_state.dart';

/// Cubit coordinating the 3-step onboarding flow (`0..2`), selected life
/// areas, and up to 2 priority areas.
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState());

  static const int totalSteps = 3;
  static const int maxPriorities = 2;

  void goToStep(int step) {
    final clamped = step.clamp(0, totalSteps - 1);
    if (clamped == state.currentStep) return;
    emit(state.copyWith(currentStep: clamped));
  }

  void nextStep() => goToStep(state.currentStep + 1);

  void previousStep() => goToStep(state.currentStep - 1);

  void toggleArea(LifeAreaId area) {
    final nextAreas = Set<LifeAreaId>.from(state.selectedAreas);
    final nextPriorities = List<LifeAreaId>.from(state.selectedPriorities);

    if (nextAreas.contains(area)) {
      nextAreas.remove(area);
      nextPriorities.remove(area);
    } else {
      nextAreas.add(area);
    }

    emit(
      state.copyWith(
        selectedAreas: nextAreas,
        selectedPriorities: nextPriorities,
      ),
    );
  }

  /// Toggles [area] in [OnboardingState.selectedPriorities].
  /// Returns `false` when the 2-priority cap is already reached.
  bool togglePriority(LifeAreaId area) {
    if (!state.selectedAreas.contains(area)) return false;

    final nextPriorities = List<LifeAreaId>.from(state.selectedPriorities);
    if (nextPriorities.contains(area)) {
      nextPriorities.remove(area);
      emit(state.copyWith(selectedPriorities: nextPriorities));
      return true;
    }

    if (nextPriorities.length >= maxPriorities) {
      return false;
    }

    nextPriorities.add(area);
    emit(state.copyWith(selectedPriorities: nextPriorities));
    return true;
  }

  /// Resolves final area and priority IDs for registration persistence,
  /// defaulting to `['well', 'learn']` and `['learn']` when none were picked.
  OnboardingSelections resolveSelectionsForRegistration() {
    if (state.selectedAreas.isEmpty) {
      return OnboardingSelections.defaults;
    }

    final areas = state.orderedSelectedAreas.map((e) => e.name).toList();
    final priorities = state.selectedPriorities.isNotEmpty
        ? state.selectedPriorities.map((e) => e.name).toList()
        : (state.selectedAreas.contains(LifeAreaId.learn)
            ? const ['learn']
            : [areas.first]);

    return OnboardingSelections(
      activeAreas: areas,
      priorities: priorities,
    );
  }
}
