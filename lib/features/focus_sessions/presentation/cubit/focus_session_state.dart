import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';

/// Immutable state managing Setup, Active Timer, Post-Session Reflection,
/// Summary, and Session History.
class FocusSessionState {
  const FocusSessionState({
    this.goal = '',
    this.taskType = FocusTaskType.problems,
    this.durationMinutes = 25,
    this.stressLevel = 2,
    this.energyLevel = 4,
    this.phoneLocation = PhoneLocation.away,
    this.caffeineStatus = CaffeineStatus.none,
    this.hungerStatus = HungerStatus.full,
    this.todayEstimateScore,
    this.plannedSeconds = 25 * 60,
    this.remainingSeconds = 25 * 60,
    this.isFastMode = false,
    this.isTimerRunning = false,
    this.isCompleted = false,
    this.isAbandoned = false,
    this.cheerIndex = 0,
    this.breaksBucket = BreaksBucket.zero,
    this.distractionsBucket = DistractionsBucket.zero,
    this.goalOutcome,
    this.focusRating,
    this.difficultyRating,
    this.isSaving = false,
    this.isLoadingHistory = false,
    this.activeRecord,
    this.history = const [],
  });

  // Setup
  final String goal;
  final FocusTaskType taskType;
  final int durationMinutes;
  final int stressLevel;
  final int energyLevel;
  final PhoneLocation phoneLocation;
  final CaffeineStatus caffeineStatus;
  final HungerStatus hungerStatus;
  final int? todayEstimateScore;

  // Active timer
  final int plannedSeconds;
  final int remainingSeconds;
  final bool isFastMode;
  final bool isTimerRunning;
  final bool isCompleted;
  final bool isAbandoned;
  final int cheerIndex;

  // Post-session reflection
  final BreaksBucket breaksBucket;
  final DistractionsBucket distractionsBucket;
  final GoalOutcome? goalOutcome;
  final int? focusRating;
  final int? difficultyRating;
  final bool isSaving;
  final bool isLoadingHistory;

  // Summary & history
  final FocusSessionRecord? activeRecord;
  final List<FocusSessionRecord> history;

  int get elapsedSeconds => (plannedSeconds - remainingSeconds).clamp(0, plannedSeconds);

  bool get hasGoal => goal.trim().isNotEmpty;

  bool get canSaveReflection =>
      focusRating != null && (!hasGoal || goalOutcome != null);

  static const _sentinel = Object();

  FocusSessionState copyWith({
    String? goal,
    FocusTaskType? taskType,
    int? durationMinutes,
    int? stressLevel,
    int? energyLevel,
    PhoneLocation? phoneLocation,
    CaffeineStatus? caffeineStatus,
    HungerStatus? hungerStatus,
    Object? todayEstimateScore = _sentinel,
    int? plannedSeconds,
    int? remainingSeconds,
    bool? isFastMode,
    bool? isTimerRunning,
    bool? isCompleted,
    bool? isAbandoned,
    int? cheerIndex,
    BreaksBucket? breaksBucket,
    DistractionsBucket? distractionsBucket,
    Object? goalOutcome = _sentinel,
    Object? focusRating = _sentinel,
    Object? difficultyRating = _sentinel,
    bool? isSaving,
    bool? isLoadingHistory,
    Object? activeRecord = _sentinel,
    List<FocusSessionRecord>? history,
  }) {
    return FocusSessionState(
      goal: goal ?? this.goal,
      taskType: taskType ?? this.taskType,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      stressLevel: stressLevel ?? this.stressLevel,
      energyLevel: energyLevel ?? this.energyLevel,
      phoneLocation: phoneLocation ?? this.phoneLocation,
      caffeineStatus: caffeineStatus ?? this.caffeineStatus,
      hungerStatus: hungerStatus ?? this.hungerStatus,
      todayEstimateScore: identical(todayEstimateScore, _sentinel)
          ? this.todayEstimateScore
          : todayEstimateScore as int?,
      plannedSeconds: plannedSeconds ?? this.plannedSeconds,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      isFastMode: isFastMode ?? this.isFastMode,
      isTimerRunning: isTimerRunning ?? this.isTimerRunning,
      isCompleted: isCompleted ?? this.isCompleted,
      isAbandoned: isAbandoned ?? this.isAbandoned,
      cheerIndex: cheerIndex ?? this.cheerIndex,
      breaksBucket: breaksBucket ?? this.breaksBucket,
      distractionsBucket: distractionsBucket ?? this.distractionsBucket,
      goalOutcome: identical(goalOutcome, _sentinel)
          ? this.goalOutcome
          : goalOutcome as GoalOutcome?,
      focusRating: identical(focusRating, _sentinel)
          ? this.focusRating
          : focusRating as int?,
      difficultyRating: identical(difficultyRating, _sentinel)
          ? this.difficultyRating
          : difficultyRating as int?,
      isSaving: isSaving ?? this.isSaving,
      isLoadingHistory: isLoadingHistory ?? this.isLoadingHistory,
      activeRecord: identical(activeRecord, _sentinel)
          ? this.activeRecord
          : activeRecord as FocusSessionRecord?,
      history: history ?? this.history,
    );
  }
}
