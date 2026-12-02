import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/features/home/data/models/daily_check_in_model.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_state.dart';

/// Local interactive UI cubit for Home dashboard & Daily Check-in mock state.
class HomeUiCubit extends Cubit<HomeUiState> {
  HomeUiCubit() : super(const HomeUiState());

  void selectMood(int value) {
    emit(state.copyWith(mood: value));
  }

  void selectEnergy(int value) {
    emit(state.copyWith(energy: value));
  }

  void selectMentalLoad(int value) {
    emit(state.copyWith(mentalLoad: value));
  }

  void selectFocusLevel(int value) {
    emit(state.copyWith(focusLevel: value.clamp(1, 5)));
  }

  void toggleMentalLoadExpanded() {
    emit(state.copyWith(isMentalLoadExpanded: !state.isMentalLoadExpanded));
  }

  void toggleStudySectionExpanded() {
    emit(state.copyWith(isStudySectionExpanded: !state.isStudySectionExpanded));
  }

  /// Calculates an experimental mock productivity score (5-98) and stores the
  /// check-in result in local UI state.
  DailyCheckInModel submitDailyCheckIn({
    required double sleepHours,
    required double plannedStudyHours,
    required double phoneHoursYesterday,
    required int stressLevel,
    int? focusLevel,
  }) {
    final effectiveFocus = (focusLevel ?? state.focusLevel).clamp(1, 5);
    final sleepFactor = ((sleepHours - 4.0) * 7.5).clamp(-15.0, 30.0);
    final studyFactor = (plannedStudyHours * 3.2).clamp(0.0, 26.0);
    final phonePenalty = (phoneHoursYesterday * 2.8).clamp(0.0, 28.0);
    final stressPenalty = ((stressLevel - 1) * 7.5).clamp(0.0, 30.0);
    final focusFactor = ((effectiveFocus - 3) * 5.0).clamp(-10.0, 10.0);
    final rawScore = (60.0 +
            sleepFactor +
            studyFactor +
            focusFactor -
            phonePenalty -
            stressPenalty)
        .round()
        .clamp(5, 98);

    final model = DailyCheckInModel(
      sleepHours: sleepHours,
      plannedStudyHours: plannedStudyHours,
      phoneHoursYesterday: phoneHoursYesterday,
      stressLevel: stressLevel,
      focusLevel: effectiveFocus,
      score: rawScore,
    );
    emit(
      state.copyWith(
        focusLevel: effectiveFocus,
        checkIn: model,
        isStudySectionExpanded: true,
      ),
    );
    return model;
  }

  void saveRecommendationToLibrary(String id) {
    final updated = Set<String>.from(state.savedRecIds)..add(id);
    emit(state.copyWith(savedRecIds: updated));
  }

  void markRecommendationHelpful(String id) {
    final updated = Set<String>.from(state.helpfulRecIds)..add(id);
    emit(state.copyWith(helpfulRecIds: updated));
  }

  void nextRecommendation(int totalCount) {
    if (totalCount <= 1) return;
    emit(
      state.copyWith(
        featuredRecIndex: (state.featuredRecIndex + 1) % totalCount,
      ),
    );
  }

  void resetDemo() {
    emit(
      const HomeUiState(
        mood: null,
        energy: null,
        mentalLoad: null,
        focusLevel: 3,
        isMentalLoadExpanded: false,
        isStudySectionExpanded: false,
        checkIn: null,
      ),
    );
  }
}
