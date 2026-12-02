import 'package:flutter/material.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';

/// Top-level sub-tabs inside [PlannerView].
enum PlannerSubTab { myPlan, deadlines }

/// Immutable task/activity item displayed in Today or Upcoming sections.
class PlannerItemModel {
  const PlannerItemModel({
    required this.id,
    required this.title,
    required this.durationMinutes,
    required this.scheduledDate,
    this.areaId,
    this.isDone = false,
    this.isImportant = false,
    this.startTime,
    this.endTime,
    this.isOverdue = false,
    this.dueLabel,
    this.suggestionAreaId,
  });

  final String id;
  final String title;
  final int durationMinutes;
  final DateTime scheduledDate;
  final LifeAreaId? areaId;
  final bool isDone;
  final bool isImportant;
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final bool isOverdue;
  final String? dueLabel;
  final LifeAreaId? suggestionAreaId;

  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  bool isFutureComparedTo(DateTime reference) =>
      dateOnly(scheduledDate).isAfter(dateOnly(reference));

  PlannerItemModel copyWith({
    bool? isDone,
  }) {
    return PlannerItemModel(
      id: id,
      title: title,
      durationMinutes: durationMinutes,
      scheduledDate: scheduledDate,
      areaId: areaId,
      isDone: isDone ?? this.isDone,
      isImportant: isImportant,
      startTime: startTime,
      endTime: endTime,
      isOverdue: isOverdue,
      dueLabel: dueLabel,
      suggestionAreaId: suggestionAreaId,
    );
  }
}
