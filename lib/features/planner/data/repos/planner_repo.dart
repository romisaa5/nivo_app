import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/planner/data/datasources/planner_firestore_data_source.dart';
import 'package:nivo/features/planner/data/models/planner_deadline_model.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';

/// Repository backing Planner tasks, deadlines, and daily capacity with
/// Cloud Firestore under `users/{uid}`.
class PlannerRepo {
  const PlannerRepo(this._dataSource);

  final PlannerFirestoreDataSource _dataSource;

  Future<({int hours, List<PlannerItemModel> tasks, List<PlannerDeadlineModel> deadlines})>
      loadAll() async {
    try {
      final results = await Future.wait([
        _dataSource.fetchAvailableHours(),
        _dataSource.fetchTasks(),
        _dataSource.fetchDeadlines(),
      ]);
      return (
        hours: results[0] as int,
        tasks: results[1] as List<PlannerItemModel>,
        deadlines: results[2] as List<PlannerDeadlineModel>,
      );
    } catch (_) {
      return (
        hours: 2,
        tasks: const <PlannerItemModel>[],
        deadlines: const <PlannerDeadlineModel>[],
      );
    }
  }

  Future<void> saveAvailableHours(int hours) async {
    try {
      await _dataSource.saveAvailableHours(hours);
    } catch (_) {}
  }

  Future<void> saveTask(PlannerItemModel item) async {
    try {
      await _dataSource.saveTask(item);
    } catch (_) {}
  }

  Future<void> setTaskDone(String id, bool isDone) async {
    try {
      await _dataSource.updateTask(id, {'isDone': isDone});
    } catch (_) {}
  }

  Future<void> setTaskImportant(String id, bool isImportant) async {
    try {
      await _dataSource.updateTask(id, {'isHighPriority': isImportant});
    } catch (_) {}
  }

  Future<void> moveTaskSchedule(
    String id, {
    DateTime? date,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
  }) async {
    final patch = <String, dynamic>{};
    if (date != null) {
      patch['date'] =
          DateFormat('yyyy-MM-dd', 'en').format(PlannerItemModel.dateOnly(date));
    }
    if (startTime != null) {
      patch['startTime'] =
          '${startTime.hour.toString().padLeft(2, '0')}:${startTime.minute.toString().padLeft(2, '0')}';
    }
    if (endTime != null) {
      patch['endTime'] =
          '${endTime.hour.toString().padLeft(2, '0')}:${endTime.minute.toString().padLeft(2, '0')}';
    }
    if (patch.isEmpty) return;
    try {
      await _dataSource.updateTask(id, patch);
    } catch (_) {}
  }

  Future<void> deleteTask(String id) async {
    try {
      await _dataSource.deleteTask(id);
    } catch (_) {}
  }

  Future<void> deleteTasksBatch(Iterable<String> ids) async {
    for (final id in ids) {
      await deleteTask(id);
    }
  }

  Future<void> saveDeadline(PlannerDeadlineModel deadline) async {
    try {
      await _dataSource.saveDeadline(deadline);
    } catch (_) {}
  }

  Future<void> deleteDeadline(String id) async {
    try {
      await _dataSource.deleteDeadline(id);
    } catch (_) {}
  }

  Future<PlannerItemModel> createAndSaveTask({
    required String title,
    required int durationMinutes,
    DateTime? scheduledDate,
    LifeAreaId? areaId,
    bool isImportant = false,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    LifeAreaId? suggestionAreaId,
  }) async {
    final item = PlannerItemModel(
      id: 'plan_${DateTime.now().microsecondsSinceEpoch}',
      title: title.trim(),
      durationMinutes: durationMinutes.clamp(5, 240),
      scheduledDate: PlannerItemModel.dateOnly(scheduledDate ?? DateTime.now()),
      areaId: areaId,
      isImportant: isImportant,
      startTime: startTime,
      endTime: endTime,
      suggestionAreaId: suggestionAreaId,
    );
    await saveTask(item);
    return item;
  }
}
