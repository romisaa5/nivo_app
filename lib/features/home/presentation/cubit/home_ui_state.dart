import 'package:nivo/features/home/data/models/daily_check_in_model.dart';

/// Immutable UI state for [HomeView] and [DailyCheckInView].
class HomeUiState {
  const HomeUiState({
    this.mood,
    this.energy,
    this.mentalLoad,
    this.focusLevel = 3,
    this.isMentalLoadExpanded = false,
    this.isStudySectionExpanded = false,
    this.isLoadingHome = false,
    this.isSubmittingCheckIn = false,
    this.checkInErrorMessage,
    this.streakDays = 0,
    this.checkIn,
    this.featuredRecIndex = 0,
    this.savedRecIds = const {},
    this.helpfulRecIds = const {},
  });

  final int? mood;
  final int? energy;
  final int? mentalLoad;
  final int focusLevel;
  final bool isMentalLoadExpanded;
  final bool isStudySectionExpanded;
  final bool isLoadingHome;
  final bool isSubmittingCheckIn;
  final String? checkInErrorMessage;
  final int streakDays;
  final DailyCheckInModel? checkIn;
  final int featuredRecIndex;
  final Set<String> savedRecIds;
  final Set<String> helpfulRecIds;

  static const _sentinel = Object();

  HomeUiState copyWith({
    Object? mood = _sentinel,
    Object? energy = _sentinel,
    Object? mentalLoad = _sentinel,
    int? focusLevel,
    bool? isMentalLoadExpanded,
    bool? isStudySectionExpanded,
    bool? isLoadingHome,
    bool? isSubmittingCheckIn,
    Object? checkInErrorMessage = _sentinel,
    int? streakDays,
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
      isLoadingHome: isLoadingHome ?? this.isLoadingHome,
      isSubmittingCheckIn: isSubmittingCheckIn ?? this.isSubmittingCheckIn,
      checkInErrorMessage: identical(checkInErrorMessage, _sentinel)
          ? this.checkInErrorMessage
          : checkInErrorMessage as String?,
      streakDays: streakDays ?? this.streakDays,
      checkIn: identical(checkIn, _sentinel)
          ? this.checkIn
          : checkIn as DailyCheckInModel?,
      featuredRecIndex: featuredRecIndex ?? this.featuredRecIndex,
      savedRecIds: savedRecIds ?? this.savedRecIds,
      helpfulRecIds: helpfulRecIds ?? this.helpfulRecIds,
    );
  }
}
