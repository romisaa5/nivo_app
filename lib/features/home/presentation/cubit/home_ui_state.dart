import 'package:nivo/features/home/data/models/daily_check_in_model.dart';

/// Immutable UI state for [HomeView] and [DailyCheckInView].
class HomeUiState {
  const HomeUiState({
    this.mood = 3,
    this.energy = 5,
    this.mentalLoad,
    this.focusLevel = 3,
    this.isMentalLoadExpanded = false,
    this.isStudySectionExpanded = false,
    this.streakDays = 3,
    this.completedSessionsToday = 2,
    this.nearestDeadlineDaysLeft = 4,
    this.checkIn,
    this.featuredRecIndex = 0,
    this.savedRecIds = const {},
    this.helpfulRecIds = const {},
    this.weeklySessionsCount = 9,
    this.weeklyStudyTotalMinutes = 435,
    this.goalsAchieved = 7,
    this.goalsTotal = 10,
    this.avgFocus = 4.1,
    this.completedTotalSessions = 14,
    this.unlockTargetSessions = 20,
  });

  final int? mood;
  final int? energy;
  final int? mentalLoad;
  final int focusLevel;
  final bool isMentalLoadExpanded;
  final bool isStudySectionExpanded;
  final int streakDays;
  final int completedSessionsToday;
  final int nearestDeadlineDaysLeft;
  final DailyCheckInModel? checkIn;
  final int featuredRecIndex;
  final Set<String> savedRecIds;
  final Set<String> helpfulRecIds;
  final int weeklySessionsCount;
  final int weeklyStudyTotalMinutes;
  final int goalsAchieved;
  final int goalsTotal;
  final double avgFocus;
  final int completedTotalSessions;
  final int unlockTargetSessions;

  static const _sentinel = Object();

  HomeUiState copyWith({
    Object? mood = _sentinel,
    Object? energy = _sentinel,
    Object? mentalLoad = _sentinel,
    int? focusLevel,
    bool? isMentalLoadExpanded,
    bool? isStudySectionExpanded,
    int? streakDays,
    int? completedSessionsToday,
    int? nearestDeadlineDaysLeft,
    Object? checkIn = _sentinel,
    int? featuredRecIndex,
    Set<String>? savedRecIds,
    Set<String>? helpfulRecIds,
  }) {
    return HomeUiState(
      mood: identical(mood, _sentinel) ? this.mood : mood as int?,
      energy: identical(energy, _sentinel) ? this.energy : energy as int?,
      mentalLoad: identical(mentalLoad, _sentinel)
          ? this.mentalLoad
          : mentalLoad as int?,
      focusLevel: focusLevel ?? this.focusLevel,
      isMentalLoadExpanded: isMentalLoadExpanded ?? this.isMentalLoadExpanded,
      isStudySectionExpanded:
          isStudySectionExpanded ?? this.isStudySectionExpanded,
      streakDays: streakDays ?? this.streakDays,
      completedSessionsToday:
          completedSessionsToday ?? this.completedSessionsToday,
      nearestDeadlineDaysLeft:
          nearestDeadlineDaysLeft ?? this.nearestDeadlineDaysLeft,
      checkIn: identical(checkIn, _sentinel)
          ? this.checkIn
          : checkIn as DailyCheckInModel?,
      featuredRecIndex: featuredRecIndex ?? this.featuredRecIndex,
      savedRecIds: savedRecIds ?? this.savedRecIds,
      helpfulRecIds: helpfulRecIds ?? this.helpfulRecIds,
    );
  }
}
