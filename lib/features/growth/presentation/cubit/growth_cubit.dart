import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/core/di/service_locator.dart';
import 'package:nivo/features/growth/data/mock_growth_data.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/data/models/mood_day_entry.dart';
import 'package:nivo/features/growth/data/models/reflection_note_model.dart';
import 'package:nivo/features/growth/data/repos/growth_repo.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_state.dart';

/// Interactive cubit managing Growth ("رحلتي") areas, priorities, 7-day
/// completions, mood history, and reflections backed by Cloud Firestore.
class GrowthCubit extends Cubit<GrowthState> {
  GrowthCubit({
    bool isArabic = true,
    GrowthRepo? repo,
  })  : _repo = repo ?? getIt<GrowthRepo>(),
        super(_emptyInitialState()) {
    loadGrowthData();
  }

  final GrowthRepo _repo;

  static GrowthState _emptyInitialState() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return GrowthState(
      activeAreas: MockGrowthData.defaultActiveAreas,
      priorityAreas: MockGrowthData.defaultPriorities,
      completionsByArea: const {},
      moodHistory: List.generate(
        7,
        (i) => MoodDayEntry(date: today.subtract(Duration(days: 6 - i))),
      ),
      reflections: const [],
    );
  }

  Future<void> loadGrowthData() async {
    final loaded = await _repo.loadAll();
    if (isClosed) return;
    emit(
      state.copyWith(
        activeAreas: loaded.activeAreas,
        priorityAreas: loaded.priorities,
        completionsByArea: loaded.completions,
        moodHistory: loaded.moodHistory,
        reflections: loaded.reflections,
      ),
    );
  }

  void selectTab(GrowthTab tab) {
    if (state.activeTab == tab) return;
    emit(state.copyWith(activeTab: tab));
    if (tab == GrowthTab.moodReflections) {
      unawaited(loadGrowthData());
    }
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
    unawaited(
      _repo.saveAreaSettings(
        activeAreas: nextActive,
        priorities: nextPriorities,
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
      unawaited(
        _repo.saveAreaSettings(
          activeAreas: state.activeAreas,
          priorities: nextPriorities,
        ),
      );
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
    unawaited(
      _repo.saveAreaSettings(
        activeAreas: nextActive,
        priorities: nextPriorities,
      ),
    );
    return true;
  }

  /// Sets a priority area from Nevo Chat NLU (`parea`), optionally replacing
  /// an existing priority when the 2-priority cap is reached.
  void applyPriorityUpdate({
    required LifeAreaId areaId,
    LifeAreaId? replaceId,
  }) {
    final nextActive = Set<LifeAreaId>.from(state.activeAreas)..add(areaId);
    final nextPriorities = List<LifeAreaId>.from(state.priorityAreas);

    if (!nextPriorities.contains(areaId)) {
      if (nextPriorities.length >= 2) {
        if (replaceId != null && nextPriorities.contains(replaceId)) {
          nextPriorities.remove(replaceId);
        } else {
          nextPriorities.removeLast();
        }
      }
      nextPriorities.add(areaId);
    }

    emit(
      state.copyWith(
        activeAreas: nextActive,
        priorityAreas: nextPriorities,
      ),
    );
    unawaited(
      _repo.saveAreaSettings(
        activeAreas: nextActive,
        priorities: nextPriorities,
      ),
    );
  }

  void recordCompletion(LifeAreaId id) {
    final now = DateTime.now();
    final nextMap = Map<LifeAreaId, List<DateTime>>.from(
      state.completionsByArea.map(
        (key, value) => MapEntry(key, List<DateTime>.from(value)),
      ),
    );
    nextMap.putIfAbsent(id, () => []).add(now);
    emit(state.copyWith(completionsByArea: nextMap));
    unawaited(_repo.recordCompletion(id, now));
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
    unawaited(_repo.saveReflection(entry));
  }

  void deleteReflection(String id) {
    final next = state.reflections.where((r) => r.id != id).toList();
    emit(state.copyWith(reflections: next));
    unawaited(_repo.deleteReflection(id));
  }

  void resetDemo(bool isArabic) {
    unawaited(loadGrowthData());
  }
}
