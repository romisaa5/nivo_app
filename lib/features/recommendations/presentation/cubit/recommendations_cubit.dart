import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/core/di/service_locator.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';
import 'package:nivo/features/recommendations/data/repos/recommendations_repo.dart';
import 'package:nivo/features/recommendations/presentation/cubit/recommendations_state.dart';

/// Interactive cubit for [RecommendationsView] managing category filters,
/// interest/level matching, card reactions with Undo, and Firestore persistence
/// under `users/{uid}.recPreferences`.
class RecommendationsCubit extends Cubit<RecommendationsState> {
  RecommendationsCubit({RecommendationsRepo? repo})
      : _repo = repo ?? getIt<RecommendationsRepo>(),
        super(const RecommendationsState()) {
    loadPreferences();
  }

  final RecommendationsRepo _repo;

  Future<void> loadPreferences() async {
    final loaded = await _repo.loadPreferences();
    if (isClosed) return;
    emit(
      state.copyWith(
        selectedInterests: loaded.interests,
        selectedLevel: loaded.level,
        interactions: loaded.interactions,
      ),
    );
  }

  void selectFilter(RecFilterCategory filter) {
    if (state.selectedFilter == filter) return;
    emit(state.copyWith(selectedFilter: filter));
  }

  void toggleProfileExpanded() {
    emit(state.copyWith(isProfileExpanded: !state.isProfileExpanded));
  }

  void toggleInterest(String topicId) {
    final next = Set<String>.from(state.selectedInterests);
    if (next.contains(topicId)) {
      next.remove(topicId);
    } else {
      next.add(topicId);
    }
    emit(state.copyWith(selectedInterests: next));
    _persist();
  }

  void selectLevel(RecLevel level) {
    final nextLevel = state.selectedLevel == level ? null : level;
    emit(state.copyWith(selectedLevel: nextLevel));
    _persist();
  }

  void react(String recId, RecInteractionType action) {
    final next = Map<String, RecInteractionType>.from(state.interactions)
      ..[recId] = action;
    emit(state.copyWith(interactions: next));
    _persist();
  }

  void undoInteraction(String recId) {
    if (!state.interactions.containsKey(recId)) return;
    final next = Map<String, RecInteractionType>.from(state.interactions)
      ..remove(recId);
    emit(state.copyWith(interactions: next));
    _persist();
  }

  void showMore() {
    emit(state.copyWith(visibleCount: state.visibleCount + 3));
  }

  void resetAll() {
    emit(const RecommendationsState());
    _persist();
  }

  void _persist() {
    unawaited(
      _repo.savePreferences(
        interests: state.selectedInterests,
        level: state.selectedLevel,
        interactions: state.interactions,
      ),
    );
  }
}
