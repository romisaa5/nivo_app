import 'package:nivo/features/recommendations/data/mock_recommendations_data.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';
import 'package:nivo/features/recommendations/data/models/rich_recommendation_model.dart';

/// Immutable UI state for [RecommendationsView].
class RecommendationsState {
  const RecommendationsState({
    this.selectedFilter = RecFilterCategory.all,
    this.selectedInterests = MockRecommendationsData.defaultInterests,
    this.selectedLevel,
    this.interactions = const {},
    this.visibleCount = 4,
    this.isProfileExpanded = false,
  });

  final RecFilterCategory selectedFilter;
  final Set<String> selectedInterests;
  final RecLevel? selectedLevel;
  final Map<String, RecInteractionType> interactions;
  final int visibleCount;
  final bool isProfileExpanded;

  static const _sentinel = Object();

  List<RichRecommendationModel> get allRankedUninteracted {
    final active = MockRecommendationsData.catalog
        .where((rec) => !interactions.containsKey(rec.id))
        .where((rec) {
      return switch (selectedFilter) {
        RecFilterCategory.all => true,
        RecFilterCategory.personalAction =>
          rec.category == RecCategory.personalAction,
        RecFilterCategory.studyMethod =>
          rec.category == RecCategory.studyMethod,
        RecFilterCategory.educationalContent =>
          rec.category == RecCategory.educationalContent,
        RecFilterCategory.growthArea =>
          rec.category == RecCategory.growthArea,
      };
    }).toList();

    active.sort((a, b) {
      final scoreB = b.computedMatchPercent(
        activeInterests: selectedInterests,
        preferredLevel: selectedLevel,
      );
      final scoreA = a.computedMatchPercent(
        activeInterests: selectedInterests,
        preferredLevel: selectedLevel,
      );
      return scoreB.compareTo(scoreA);
    });
    return active;
  }

  List<RichRecommendationModel> get displayedRecommendations =>
      allRankedUninteracted.take(visibleCount).toList();

  int get remainingCount =>
      (allRankedUninteracted.length - displayedRecommendations.length)
          .clamp(0, 999);

  RecommendationsState copyWith({
    RecFilterCategory? selectedFilter,
    Set<String>? selectedInterests,
    Object? selectedLevel = _sentinel,
    Map<String, RecInteractionType>? interactions,
    int? visibleCount,
    bool? isProfileExpanded,
  }) {
    return RecommendationsState(
      selectedFilter: selectedFilter ?? this.selectedFilter,
      selectedInterests: selectedInterests ?? this.selectedInterests,
      selectedLevel: identical(selectedLevel, _sentinel)
          ? this.selectedLevel
          : selectedLevel as RecLevel?,
      interactions: interactions ?? this.interactions,
      visibleCount: visibleCount ?? this.visibleCount,
      isProfileExpanded: isProfileExpanded ?? this.isProfileExpanded,
    );
  }
}
