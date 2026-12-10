import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/core/di/service_locator.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/planner/data/models/planner_deadline_model.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';
import 'package:nivo/features/planner/data/repos/planner_repo.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_state.dart';

/// Interactive cubit managing Today's capacity (1-4h), tasks, upcoming tasks,
/// deadlines, and high-stress plan lightening backed by Cloud Firestore.
class PlannerCubit extends Cubit<PlannerState> {
  PlannerCubit({
    required bool isArabic,
    PlannerRepo? repo,
  })  : _repo = repo ?? getIt<PlannerRepo>(),
        super(const PlannerState(tasks: [], deadlines: [])) {
    loadPlannerData();
  }

  final PlannerRepo _repo;

  Future<void> loadPlannerData() async {
    final loaded = await _repo.loadAll();
    if (isClosed) return;
    emit(
      state.copyWith(
        availableHours: loaded.hours,
        tasks: loaded.tasks,
        deadlines: loaded.deadlines,
      ),
    );
  }

  void selectTab(PlannerSubTab tab) {
    if (state.activeTab == tab) return;
    emit(state.copyWith(activeTab: tab));
  }

  void selectAvailableHours(int hours) {
    final clamped = hours.clamp(1, 4);
    emit(state.copyWith(availableHours: clamped));
    unawaited(_repo.saveAvailableHours(clamped));
  }

  void toggleTaskDone(String id) {
    bool? nextDone;
    final nextTasks = [
      for (final task in state.tasks)
        if (task.id == id)
          () {
            nextDone = !task.isDone;
            return task.copyWith(isDone: nextDone);
          }()
        else
          task,
    ];
    emit(state.copyWith(tasks: nextTasks));
    if (nextDone != null) {
      unawaited(_repo.setTaskDone(id, nextDone!));
    }
  }

  void markTaskImportant(String titleOrId, {bool isImportant = true}) {
    String? matchedId;
    final nextTasks = [
      for (final task in state.tasks)
        if (task.id == titleOrId ||
            task.title.toLowerCase().contains(titleOrId.toLowerCase()))
          () {
            matchedId = task.id;
            return task.copyWith(isImportant: isImportant);
          }()
        else
          task,
    ];
    if (matchedId == null) return;
    emit(state.copyWith(tasks: nextTasks));
    unawaited(_repo.setTaskImportant(matchedId!, isImportant));
  }

  void deleteTask(String id) {
    final nextTasks = state.tasks.where((t) => t.id != id).toList();
    emit(state.copyWith(tasks: nextTasks));
    unawaited(_repo.deleteTask(id));
  }

  void deleteTaskByTitleOrId(String query) {
    final target = state.tasks.where(
      (t) =>
          t.id == query ||
          t.title.toLowerCase().contains(query.toLowerCase()),
    );
    final first = target.firstOrNull;
    if (first == null) return;
    deleteTask(first.id);
  }

  void moveTaskSchedule(
    String query, {
    DateTime? date,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
  }) {
    String? matchedId;
    final nextTasks = [
      for (final task in state.tasks)
        if (matchedId == null &&
            (task.id == query ||
                task.title.toLowerCase().contains(query.toLowerCase())))
          () {
            matchedId = task.id;
            return task.copyWith(
              scheduledDate: date != null
                  ? PlannerItemModel.dateOnly(date)
                  : task.scheduledDate,
              startTime: startTime ?? task.startTime,
              endTime: endTime ?? task.endTime,
            );
          }()
        else
          task,
    ];
    if (matchedId == null) return;
    emit(state.copyWith(tasks: nextTasks));
    unawaited(
      _repo.moveTaskSchedule(
        matchedId!,
        date: date,
        startTime: startTime,
        endTime: endTime,
      ),
    );
  }

  void addTask({
    required String title,
    required int durationMinutes,
    DateTime? scheduledDate,
    LifeAreaId? areaId,
    bool isImportant = false,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    LifeAreaId? suggestionAreaId,
  }) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    final clampedMinutes = durationMinutes.clamp(5, 240);
    final date = PlannerItemModel.dateOnly(scheduledDate ?? DateTime.now());
    final item = PlannerItemModel(
      id: 'plan_${DateTime.now().microsecondsSinceEpoch}',
      title: trimmed,
      durationMinutes: clampedMinutes,
      scheduledDate: date,
      areaId: areaId,
      isImportant: isImportant,
      startTime: startTime,
      endTime: endTime,
      suggestionAreaId: suggestionAreaId,
    );
    emit(state.copyWith(tasks: [item, ...state.tasks]));
    unawaited(_repo.saveTask(item));
  }

  /// Keeps only already-completed today tasks, priority/important today tasks,
  /// and upcoming future tasks, removing trimmed items in Firestore.
  void lightenPlan(List<LifeAreaId> priorityAreas) {
    final now = DateTime.now();
    final removedIds = <String>[];
    final filtered = state.tasks.where((task) {
      if (task.isFutureComparedTo(now)) return true;
      if (task.isDone) return true;
      if (task.isImportant) return true;
      if (task.areaId != null && priorityAreas.contains(task.areaId)) {
        return true;
      }
      removedIds.add(task.id);
      return false;
    }).toList();

    emit(
      state.copyWith(
        tasks: filtered,
        isLightenDismissed: true,
      ),
    );
    if (removedIds.isNotEmpty) {
      unawaited(_repo.deleteTasksBatch(removedIds));
    }
  }

  void reorderTodayPrioritiesFirst(List<LifeAreaId> priorityAreas) {
    final now = DateTime.now();
    final today = <PlannerItemModel>[];
    final upcoming = <PlannerItemModel>[];
    for (final task in state.tasks) {
      if (task.isFutureComparedTo(now)) {
        upcoming.add(task);
      } else {
        today.add(task);
      }
    }
    today.sort((a, b) {
      if (a.isDone != b.isDone) return a.isDone ? 1 : -1;
      if (a.isImportant != b.isImportant) return a.isImportant ? -1 : 1;
      final aPrio = a.areaId != null && priorityAreas.contains(a.areaId);
      final bPrio = b.areaId != null && priorityAreas.contains(b.areaId);
      if (aPrio != bPrio) return aPrio ? -1 : 1;
      return 0;
    });
    emit(state.copyWith(tasks: [...today, ...upcoming]));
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
    unawaited(_repo.saveDeadline(item));
  }

  void deleteDeadline(String id) {
    final next = state.deadlines.where((d) => d.id != id).toList();
    emit(state.copyWith(deadlines: next));
    unawaited(_repo.deleteDeadline(id));
  }

  void resetDemo(bool isArabic) {
    unawaited(loadPlannerData());
  }
}
