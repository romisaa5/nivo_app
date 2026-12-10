import 'package:nivo/features/growth/data/mock_growth_data.dart';
import 'package:nivo/features/growth/data/models/growth_recommendation_model.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/data/models/mood_day_entry.dart';
import 'package:nivo/features/growth/data/models/reflection_note_model.dart';

/// Sub-tabs inside [GrowthView].
enum GrowthTab { myAreas, moodReflections }

/// Immutable UI state for the Growth ("رحلتي") feature.
class GrowthState {
  const GrowthState({
    this.activeTab = GrowthTab.myAreas,
    required this.activeAreas,
    required this.priorityAreas,
    required this.completionsByArea,
    this.isOtherAreasExpanded = false,
    this.savedRecIds = const {},
    this.helpfulRecIds = const {},
    this.dismissedRecIds = const {},
    required this.moodHistory,
    required this.reflections,
  });

  final GrowthTab activeTab;
  final Set<LifeAreaId> activeAreas;
  final List<LifeAreaId> priorityAreas;
  final Map<LifeAreaId, List<DateTime>> completionsByArea;
  final bool isOtherAreasExpanded;
  final Set<String> savedRecIds;
  final Set<String> helpfulRecIds;
  final Set<String> dismissedRecIds;
  final List<MoodDayEntry> moodHistory;
  final List<ReflectionNoteModel> reflections;

  /// Active areas that are not currently starred as priorities.
  List<LifeAreaId> get otherActiveAreas => LifeAreaId.values
      .where((id) => activeAreas.contains(id) && !priorityAreas.contains(id))
      .toList();

  /// Number of completions logged within the trailing 7 days for [id].
  int countLastSevenDays(LifeAreaId id) {
    final entries = completionsByArea[id];
    if (entries == null || entries.isEmpty) return 0;
    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    return entries.where((t) => !t.isBefore(cutoff)).length;
  }

  /// Up to 2 active recommendations sorted with priority areas first.
  List<GrowthRecommendationModel> get visibleRecommendations {
    final matching = MockGrowthData.catalog
        .where(
          (r) =>
              activeAreas.contains(r.areaId) && !dismissedRecIds.contains(r.id),
        )
        .toList();
    matching.sort((a, b) {
      final aPrio = priorityAreas.contains(a.areaId) ? 0 : 1;
      final bPrio = priorityAreas.contains(b.areaId) ? 0 : 1;
      return aPrio.compareTo(bPrio);
    });
    return matching.take(2).toList();
  }

  GrowthState copyWith({
    GrowthTab? activeTab,
    Set<LifeAreaId>? activeAreas,
    List<LifeAreaId>? priorityAreas,
    Map<LifeAreaId, List<DateTime>>? completionsByArea,
    bool? isOtherAreasExpanded,
    Set<String>? savedRecIds,
    Set<String>? helpfulRecIds,
    Set<String>? dismissedRecIds,
    List<MoodDayEntry>? moodHistory,
    List<ReflectionNoteModel>? reflections,
  }) {
    return GrowthState(
      activeTab: activeTab ?? this.activeTab,
      activeAreas: activeAreas ?? this.activeAreas,
      priorityAreas: priorityAreas ?? this.priorityAreas,
      completionsByArea: completionsByArea ?? this.completionsByArea,
      isOtherAreasExpanded: isOtherAreasExpanded ?? this.isOtherAreasExpanded,
      savedRecIds: savedRecIds ?? this.savedRecIds,
      helpfulRecIds: helpfulRecIds ?? this.helpfulRecIds,
      dismissedRecIds: dismissedRecIds ?? this.dismissedRecIds,
      moodHistory: moodHistory ?? this.moodHistory,
      reflections: reflections ?? this.reflections,
    );
  }
}
