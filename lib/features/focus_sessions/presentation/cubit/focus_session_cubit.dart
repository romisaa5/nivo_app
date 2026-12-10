import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/core/di/service_locator.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';
import 'package:nivo/features/focus_sessions/data/repos/focus_sessions_repo.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_state.dart';

/// Cubit managing Setup, Live Timer (1x / 60x demo speed), Reflection, Summary,
/// and Cloud Firestore Session History under `users/{uid}/sessions`.
class FocusSessionCubit extends Cubit<FocusSessionState> {
  FocusSessionCubit({
    required bool isArabic,
    int? todayEstimateScore,
    FocusSessionsRepo? repo,
  })  : _repo = repo ?? getIt<FocusSessionsRepo>(),
        super(FocusSessionState(todayEstimateScore: todayEstimateScore)) {
    loadHistory();
  }

  final FocusSessionsRepo _repo;
  Timer? _timer;

  Future<void> loadHistory() async {
    emit(state.copyWith(isLoadingHistory: true));
    final items = await _repo.fetchSessions();
    if (isClosed) return;
    emit(state.copyWith(isLoadingHistory: false, history: items));
  }

  void updateGoal(String value) => emit(state.copyWith(goal: value));

  void syncEstimateScore(int? score) {
    if (state.todayEstimateScore == score) return;
    emit(state.copyWith(todayEstimateScore: score));
  }

  void selectTaskType(FocusTaskType value) =>
      emit(state.copyWith(taskType: value));

  void selectDuration(int minutes) =>
      emit(state.copyWith(durationMinutes: minutes));

  void selectStress(int value) => emit(state.copyWith(stressLevel: value));

  void selectEnergy(int value) => emit(state.copyWith(energyLevel: value));

  void selectPhoneLocation(PhoneLocation value) =>
      emit(state.copyWith(phoneLocation: value));

  void selectCaffeineStatus(CaffeineStatus value) =>
      emit(state.copyWith(caffeineStatus: value));

  void selectHungerStatus(HungerStatus value) =>
      emit(state.copyWith(hungerStatus: value));

  /// Starts the countdown timer and resets reflection fields.
  void startSession() {
    _cancelTimer();
    final planned = state.durationMinutes * 60;
    emit(
      state.copyWith(
        plannedSeconds: planned,
        remainingSeconds: planned,
        isFastMode: false,
        isTimerRunning: true,
        isCompleted: false,
        isAbandoned: false,
        cheerIndex: 0,
        breaksBucket: BreaksBucket.zero,
        distractionsBucket: DistractionsBucket.zero,
        goalOutcome: null,
        focusRating: null,
        difficultyRating: null,
        isSaving: false,
      ),
    );
    _startTicker();
  }

  void _startTicker() {
    _cancelTimer();
    if (state.isFastMode) {
      // 60x demo speed: 15 session seconds every 250ms = 60 session sec per 1 real sec.
      _timer = Timer.periodic(const Duration(milliseconds: 250), (_) {
        _tick(15);
      });
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        _tick(1);
      });
    }
  }

  void _tick(int decrementSeconds) {
    if (isClosed || !state.isTimerRunning) return;
    final nextRemaining =
        (state.remainingSeconds - decrementSeconds).clamp(0, state.plannedSeconds);
    if (nextRemaining == 0) {
      _cancelTimer();
      emit(
        state.copyWith(
          remainingSeconds: 0,
          isTimerRunning: false,
          isCompleted: true,
          isAbandoned: false,
        ),
      );
      return;
    }
    emit(state.copyWith(remainingSeconds: nextRemaining));
  }

  void toggleSpeedMode() {
    if (!state.isTimerRunning) return;
    emit(state.copyWith(isFastMode: !state.isFastMode));
    _startTicker();
  }

  void cycleCheerMessage(int totalCount) {
    if (totalCount <= 1) return;
    emit(state.copyWith(cheerIndex: (state.cheerIndex + 1) % totalCount));
  }

  void finishEarly() {
    _cancelTimer();
    emit(
      state.copyWith(
        isTimerRunning: false,
        isCompleted: true,
        isAbandoned: false,
      ),
    );
  }

  void abandonSession() {
    _cancelTimer();
    emit(
      state.copyWith(
        isTimerRunning: false,
        isCompleted: false,
        isAbandoned: true,
      ),
    );
  }

  void selectBreaks(BreaksBucket value) =>
      emit(state.copyWith(breaksBucket: value));

  void selectDistractions(DistractionsBucket value) =>
      emit(state.copyWith(distractionsBucket: value));

  void selectGoalOutcome(GoalOutcome value) =>
      emit(state.copyWith(goalOutcome: value));

  void selectFocusRating(int value) => emit(state.copyWith(focusRating: value));

  /// Tapping the already-selected difficulty toggles it off.
  void toggleDifficultyRating(int value) {
    final next = state.difficultyRating == value ? null : value;
    emit(state.copyWith(difficultyRating: next));
  }

  Future<FocusSessionRecord?> saveCompletedSession(String fallbackTitle) async {
    if (!state.canSaveReflection || state.isSaving) return null;
    emit(state.copyWith(isSaving: true));

    final trimmedGoal = state.goal.trim();
    final record = FocusSessionRecord(
      id: 'session_${DateTime.now().millisecondsSinceEpoch}',
      title: trimmedGoal.isNotEmpty ? trimmedGoal : fallbackTitle,
      goal: trimmedGoal.isNotEmpty ? trimmedGoal : null,
      taskType: state.taskType,
      createdAt: DateTime.now(),
      plannedSeconds: state.plannedSeconds,
      actualSeconds: state.elapsedSeconds > 0 ? state.elapsedSeconds : 60,
      stressLevel: state.stressLevel,
      energyLevel: state.energyLevel,
      phoneLocation: state.phoneLocation,
      caffeineStatus: state.caffeineStatus,
      hungerStatus: state.hungerStatus,
      todayEstimateScore: state.todayEstimateScore,
      breaksBucket: state.breaksBucket,
      distractionsBucket: state.distractionsBucket,
      goalOutcome: state.hasGoal ? state.goalOutcome : null,
      focusRating: state.focusRating,
      difficultyRating: state.difficultyRating,
      isAbandoned: false,
      isMock: false,
    );

    try {
      await _repo.saveSession(record);
    } catch (_) {
      // Keep local summary responsive even when offline.
    }
    if (isClosed) return null;

    emit(
      state.copyWith(
        isSaving: false,
        activeRecord: record,
        history: [record, ...state.history],
      ),
    );
    return record;
  }

  FocusSessionRecord logAbandonedSession(String fallbackTitle) {
    final trimmedGoal = state.goal.trim();
    final record = FocusSessionRecord(
      id: 'abandoned_${DateTime.now().millisecondsSinceEpoch}',
      title: trimmedGoal.isNotEmpty ? trimmedGoal : fallbackTitle,
      goal: trimmedGoal.isNotEmpty ? trimmedGoal : null,
      taskType: state.taskType,
      createdAt: DateTime.now(),
      plannedSeconds: state.plannedSeconds,
      actualSeconds: state.elapsedSeconds > 0 ? state.elapsedSeconds : 30,
      stressLevel: state.stressLevel,
      energyLevel: state.energyLevel,
      phoneLocation: state.phoneLocation,
      caffeineStatus: state.caffeineStatus,
      hungerStatus: state.hungerStatus,
      todayEstimateScore: state.todayEstimateScore,
      isAbandoned: true,
      isMock: false,
    );
    unawaited(_repo.saveSession(record).catchError((_) {}));
    emit(
      state.copyWith(
        activeRecord: record,
        history: [record, ...state.history],
      ),
    );
    return record;
  }

  void discardSession() {
    _cancelTimer();
    emit(
      state.copyWith(
        isTimerRunning: false,
        isCompleted: false,
        isAbandoned: false,
        activeRecord: null,
      ),
    );
  }

  void viewRecordSummary(FocusSessionRecord record) {
    emit(state.copyWith(activeRecord: record));
  }

  void prepareNewSession() {
    _cancelTimer();
    emit(
      state.copyWith(
        goal: '',
        isTimerRunning: false,
        isCompleted: false,
        isAbandoned: false,
        goalOutcome: null,
        focusRating: null,
        difficultyRating: null,
        activeRecord: null,
      ),
    );
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  Future<void> close() {
    _cancelTimer();
    return super.close();
  }
}
