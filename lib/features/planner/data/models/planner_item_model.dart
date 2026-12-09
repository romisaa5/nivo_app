import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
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

  bool get computedOverdue {
    if (isOverdue) return true;
    final today = dateOnly(DateTime.now());
    return !isDone && dateOnly(scheduledDate).isBefore(today);
  }

  PlannerItemModel copyWith({
    bool? isDone,
    bool? isImportant,
    DateTime? scheduledDate,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    int? durationMinutes,
  }) {
    return PlannerItemModel(
      id: id,
      title: title,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      areaId: areaId,
      isDone: isDone ?? this.isDone,
      isImportant: isImportant ?? this.isImportant,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      isOverdue: isOverdue,
      dueLabel: dueLabel,
      suggestionAreaId: suggestionAreaId,
    );
  }

  static String _formatTime24(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  static TimeOfDay? _parseTime24(String? raw) {
    if (raw == null || !raw.contains(':')) return null;
    final parts = raw.split(':');
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null) return null;
    return TimeOfDay(hour: h.clamp(0, 23), minute: m.clamp(0, 59));
  }

  static LifeAreaId? _parseArea(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    for (final id in LifeAreaId.values) {
      if (id.name == raw) return id;
    }
    return null;
  }

  Map<String, dynamic> toFirestoreJson() {
    return {
      'title': title,
      'minutes': durationMinutes,
      'area': areaId?.name,
      'date': DateFormat('yyyy-MM-dd', 'en').format(dateOnly(scheduledDate)),
      'startTime': startTime != null ? _formatTime24(startTime!) : null,
      'endTime': endTime != null ? _formatTime24(endTime!) : null,
      'due': dueLabel,
      'isHighPriority': isImportant,
      'isDone': isDone,
      'suggestionArea': suggestionAreaId?.name,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  static PlannerItemModel fromFirestoreDoc(
    String id,
    Map<String, dynamic> data,
  ) {
    final parsedDate = DateTime.tryParse(data['date']?.toString() ?? '') ??
        dateOnly(DateTime.now());
    final done = data['isDone'] == true;
    final overdue = !done && dateOnly(parsedDate).isBefore(dateOnly(DateTime.now()));

    return PlannerItemModel(
      id: id,
      title: data['title']?.toString() ?? '',
      durationMinutes: ((data['minutes'] as num?)?.toInt() ?? 15).clamp(5, 240),
      scheduledDate: dateOnly(parsedDate),
      areaId: _parseArea(data['area']?.toString()),
      isDone: done,
      isImportant: data['isHighPriority'] == true,
      startTime: _parseTime24(data['startTime']?.toString()),
      endTime: _parseTime24(data['endTime']?.toString()),
      isOverdue: overdue,
      dueLabel: data['due']?.toString(),
      suggestionAreaId: _parseArea(data['suggestionArea']?.toString()),
    );
  }
}
