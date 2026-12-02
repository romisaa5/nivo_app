import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';
import 'package:nivo/features/recommendations/presentation/cubit/recommendations_state.dart';

/// Interactive local cubit for [RecommendationsView] managing category
/// filters, interest/level matching, card reactions with Undo, and pagination.
class RecommendationsCubit extends Cubit<RecommendationsState> {
  RecommendationsCubit() : super(const RecommendationsState());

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
  }

  void selectLevel(RecLevel level) {
    final nextLevel = state.selectedLevel == level ? null : level;
    emit(state.copyWith(selectedLevel: nextLevel));
  }

  void react(String recId, RecInteractionType action) {
    final next = Map<String, RecInteractionType>.from(state.interactions)
      ..[recId] = action;
    emit(state.copyWith(interactions: next));
  }

  void undoInteraction(String recId) {
    if (!state.interactions.containsKey(recId)) return;
    final next = Map<String, RecInteractionType>.from(state.interactions)
      ..remove(recId);
    emit(state.copyWith(interactions: next));
  }

  void showMore() {
    emit(state.copyWith(visibleCount: state.visibleCount + 3));
  }

  void resetAll() {
    emit(const RecommendationsState());
  }
}
