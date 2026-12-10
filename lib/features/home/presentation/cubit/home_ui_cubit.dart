import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/core/di/service_locator.dart';
import 'package:nivo/core/networking/api_result.dart';
import 'package:nivo/features/home/data/models/daily_check_in_model.dart';
import 'package:nivo/features/home/data/repos/home_repo.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_state.dart';

/// Cubit managing Home dashboard daily check-in (FastAPI prediction + Cloud
/// Firestore persistence), quick mood selectors, and recommendation actions.
class HomeUiCubit extends Cubit<HomeUiState> {
  HomeUiCubit({HomeRepo? homeRepo})
      : _homeRepo = homeRepo ?? getIt<HomeRepo>(),
        super(const HomeUiState()) {
    loadHomeData();
  }

  final HomeRepo _homeRepo;

  Future<void> loadHomeData() async {
    emit(state.copyWith(isLoadingHome: true));
    final today = await _homeRepo.loadTodaySnapshot();
    final recent = await _homeRepo.loadRecentCheckIns(limit: 30);
    if (isClosed) return;

    final streak = _computeCheckInStreak(recent);
    emit(
      state.copyWith(
        isLoadingHome: false,
        mood: today.mood,
        energy: today.energy,
        mentalLoad: today.mentalLoad,
        focusLevel: today.focusLevel,
        checkIn: today.checkIn,
        isStudySectionExpanded: today.checkIn != null,
        streakDays: streak,
      ),
    );
  }

  int _computeCheckInStreak(List<Map<String, dynamic>> docs) {
    if (docs.isEmpty) return 0;
    final dates = docs
        .map((d) => DateTime.tryParse(d['dateKey']?.toString() ?? ''))
        .whereType<DateTime>()
        .map((d) => DateTime(d.year, d.month, d.day))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));
    if (dates.isEmpty) return 0;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (today.difference(dates.first).inDays > 1) return 0;

    var streak = 1;
    for (int i = 0; i < dates.length - 1; i++) {
      if (dates[i].difference(dates[i + 1]).inDays == 1) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }

  void selectMood(int value) {
    emit(state.copyWith(mood: value));
    _homeRepo.saveDailyMoodState(mood: value);
  }

  void selectEnergy(int value) {
    emit(state.copyWith(energy: value));
    _homeRepo.saveDailyMoodState(energy: value);
  }

  void selectMentalLoad(int value) {
    emit(state.copyWith(mentalLoad: value));
    _homeRepo.saveDailyMoodState(mentalLoad: value);
  }

  void selectFocusLevel(int value) {
    final clamped = value.clamp(1, 5);
    emit(state.copyWith(focusLevel: clamped));
    _homeRepo.saveDailyMoodState(focusLevel: clamped);
  }

  void toggleMentalLoadExpanded() {
    emit(state.copyWith(isMentalLoadExpanded: !state.isMentalLoadExpanded));
  }

  void toggleStudySectionExpanded() {
    emit(state.copyWith(isStudySectionExpanded: !state.isStudySectionExpanded));
  }

  /// Submits check-in to the FastAPI model (`POST /predict`), saves the
  /// returned score in Firestore, and updates local UI state.
  Future<ApiResult<DailyCheckInModel>> submitDailyCheckIn({
    required double sleepHours,
    required double plannedStudyHours,
    required double phoneHoursYesterday,
    required int stressLevel,
    int? focusLevel,
  }) async {
    if (state.isSubmittingCheckIn) {
      return ApiFailure<DailyCheckInModel>(
        message: state.checkInErrorMessage ?? '',
      );
    }

    final effectiveFocus = (focusLevel ?? state.focusLevel).clamp(1, 5);
    emit(
      state.copyWith(
        isSubmittingCheckIn: true,
        checkInErrorMessage: null,
      ),
    );

    final result = await _homeRepo.submitDailyCheckIn(
      sleepHours: sleepHours,
      plannedStudyHours: plannedStudyHours,
      phoneHoursYesterday: phoneHoursYesterday,
      stressLevel: stressLevel,
      focusLevel: effectiveFocus,
    );

    if (isClosed) return result;

    result.when(
      success: (model) {
        emit(
          state.copyWith(
            isSubmittingCheckIn: false,
            checkInErrorMessage: null,
            focusLevel: model.focusLevel,
            checkIn: model,
            isStudySectionExpanded: true,
          ),
        );
      },
      failure: (err) {
        emit(
          state.copyWith(
            isSubmittingCheckIn: false,
            checkInErrorMessage: err.message,
          ),
        );
      },
    );

    return result;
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
