import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/features/growth/data/mock_growth_data.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/data/models/reflection_note_model.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_state.dart';

/// Interactive local state cubit managing Growth ("رحلتي") areas, priorities,
/// 7-day completions, area recommendations, mood history, and reflections.
class GrowthCubit extends Cubit<GrowthState> {
  GrowthCubit({bool isArabic = true}) : super(_initialState(isArabic));

  static GrowthState _initialState(bool isArabic) => GrowthState(
        activeAreas: MockGrowthData.defaultActiveAreas,
        priorityAreas: MockGrowthData.defaultPriorities,
        completionsByArea: MockGrowthData.initialCompletions(),
        moodHistory: MockGrowthData.initialMoodHistory(),
        reflections: MockGrowthData.initialReflections(isArabic),
      );

  void selectTab(GrowthTab tab) {
    if (state.activeTab == tab) return;
    emit(state.copyWith(activeTab: tab));
  }

  void toggleAreaActive(LifeAreaId id) {
    final nextActive = Set<LifeAreaId>.from(state.activeAreas);
    final nextPriorities = List<LifeAreaId>.from(state.priorityAreas);

    if (nextActive.contains(id)) {
      nextActive.remove(id);
      nextPriorities.remove(id);
    } else {
      nextActive.add(id);
    }

    emit(
      state.copyWith(
        activeAreas: nextActive,
        priorityAreas: nextPriorities,
      ),
    );
  }

  /// Toggles priority star for [id]. Returns `false` if already at the
  /// 2-priority cap and attempting to add a third.
  bool togglePriority(LifeAreaId id) {
    final nextPriorities = List<LifeAreaId>.from(state.priorityAreas);
    if (nextPriorities.contains(id)) {
      nextPriorities.remove(id);
      emit(state.copyWith(priorityAreas: nextPriorities));
      return true;
    }

    if (nextPriorities.length >= 2) {
      return false;
    }

    final nextActive = Set<LifeAreaId>.from(state.activeAreas)..add(id);
    nextPriorities.add(id);
    emit(
      state.copyWith(
        activeAreas: nextActive,
        priorityAreas: nextPriorities,
      ),
    );
    return true;
  }

  void recordCompletion(LifeAreaId id) {
    final nextMap = Map<LifeAreaId, List<DateTime>>.from(
      state.completionsByArea.map(
        (key, value) => MapEntry(key, List<DateTime>.from(value)),
      ),
    );
    nextMap.putIfAbsent(id, () => []).add(DateTime.now());
    emit(state.copyWith(completionsByArea: nextMap));
  }

  void toggleOtherAreasExpanded() {
    emit(state.copyWith(isOtherAreasExpanded: !state.isOtherAreasExpanded));
  }

  void markRecommendationSaved(String id) {
    final nextSaved = Set<String>.from(state.savedRecIds)..add(id);
    emit(state.copyWith(savedRecIds: nextSaved));
  }

  void markRecommendationHelpful(String id) {
    final nextHelpful = Set<String>.from(state.helpfulRecIds)..add(id);
    emit(state.copyWith(helpfulRecIds: nextHelpful));
  }

  void dismissRecommendation(String id) {
    final nextDismissed = Set<String>.from(state.dismissedRecIds)..add(id);
    emit(state.copyWith(dismissedRecIds: nextDismissed));
  }

  void addReflection(String rawText) {
    final trimmed = rawText.trim();
    if (trimmed.isEmpty) return;
    final entry = ReflectionNoteModel(
      id: 'ref_${DateTime.now().microsecondsSinceEpoch}',
      text: trimmed,
      createdAt: DateTime.now(),
    );
    emit(state.copyWith(reflections: [entry, ...state.reflections]));
  }

  void deleteReflection(String id) {
    final next = state.reflections.where((r) => r.id != id).toList();
    emit(state.copyWith(reflections: next));
  }

  void resetDemo(bool isArabic) {
    emit(_initialState(isArabic));
  }
}
