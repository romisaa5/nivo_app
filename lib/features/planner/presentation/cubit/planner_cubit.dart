import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/planner/data/mock_planner_data.dart';
import 'package:nivo/features/planner/data/models/planner_deadline_model.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_state.dart';

/// Interactive local cubit managing Today's capacity (1-4h), tasks, upcoming
/// tasks, deadlines, and high-stress plan lightening.
class PlannerCubit extends Cubit<PlannerState> {
  PlannerCubit({bool isArabic = true})
      : super(
          PlannerState(
            tasks: MockPlannerData.initialTasks(isArabic),
            deadlines: MockPlannerData.initialDeadlines(isArabic),
          ),
        );

  void selectTab(PlannerSubTab tab) {
    if (state.activeTab == tab) return;
    emit(state.copyWith(activeTab: tab));
  }

  void selectAvailableHours(int hours) {
    emit(state.copyWith(availableHours: hours.clamp(1, 4)));
  }

  void toggleTaskDone(String id) {
    final nextTasks = [
      for (final task in state.tasks)
        if (task.id == id) task.copyWith(isDone: !task.isDone) else task,
    ];
    emit(state.copyWith(tasks: nextTasks));
  }

  void deleteTask(String id) {
    final nextTasks = state.tasks.where((t) => t.id != id).toList();
    emit(state.copyWith(tasks: nextTasks));
  }

  void addTask({
    required String title,
    required int durationMinutes,
    DateTime? scheduledDate,
    LifeAreaId? areaId,
    bool isImportant = false,
    LifeAreaId? suggestionAreaId,
  }) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    final clampedMinutes = durationMinutes.clamp(5, 240);
    final date =
        PlannerItemModel.dateOnly(scheduledDate ?? DateTime.now());
    final item = PlannerItemModel(
      id: 'plan_${DateTime.now().microsecondsSinceEpoch}',
      title: trimmed,
      durationMinutes: clampedMinutes,
      scheduledDate: date,
      areaId: areaId,
      isImportant: isImportant,
      suggestionAreaId: suggestionAreaId,
    );
    emit(state.copyWith(tasks: [item, ...state.tasks]));
  }

  /// Keeps only already-completed today tasks, priority/important today tasks,
  /// and upcoming future tasks.
  void lightenPlan(List<LifeAreaId> priorityAreas) {
    final now = DateTime.now();
    final filtered = state.tasks.where((task) {
      if (task.isFutureComparedTo(now)) return true;
      if (task.isDone) return true;
      if (task.isImportant) return true;
      if (task.areaId != null && priorityAreas.contains(task.areaId)) {
        return true;
      }
      return false;
    }).toList();

    emit(
      state.copyWith(
        tasks: filtered,
        isLightenDismissed: true,
      ),
    );
  }

  void dismissLightenBanner() {
    emit(state.copyWith(isLightenDismissed: true));
  }

  void addDeadline({
    required String title,
    required DateTime dueDate,
  }) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    final item = PlannerDeadlineModel(
      id: 'dl_${DateTime.now().microsecondsSinceEpoch}',
      title: trimmed,
      dueDate: PlannerItemModel.dateOnly(dueDate),
    );
    emit(state.copyWith(deadlines: [...state.deadlines, item]));
  }

  void deleteDeadline(String id) {
    final next = state.deadlines.where((d) => d.id != id).toList();
    emit(state.copyWith(deadlines: next));
  }

  void resetDemo(bool isArabic) {
    emit(
      PlannerState(
        tasks: MockPlannerData.initialTasks(isArabic),
        deadlines: MockPlannerData.initialDeadlines(isArabic),
      ),
    );
  }
}
