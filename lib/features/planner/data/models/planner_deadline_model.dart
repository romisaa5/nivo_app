import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/generated/l10n.dart';

/// Immutable important deadline (exam, submission, milestone) in Planner.
class PlannerDeadlineModel {
  const PlannerDeadlineModel({
    required this.id,
    required this.title,
    required this.dueDate,
  });

  final String id;
  final String title;
  final DateTime dueDate;

  int daysRemaining(DateTime reference) {
    final dueDay = DateTime(dueDate.year, dueDate.month, dueDate.day);
    final refDay = DateTime(reference.year, reference.month, reference.day);
    return dueDay.difference(refDay).inDays;
  }

  String badgeLabel(S s, DateTime reference) {
    final days = daysRemaining(reference);
    if (days == 0) return s.plannerDeadlineToday;
    if (days == 1) return s.plannerDeadlineTomorrow;
    if (days > 1) return s.plannerDeadlineDaysLeft(days);
    return s.plannerDeadlineOverdue(-days);
  }

  NvioChipVariant badgeVariant(DateTime reference) {
    final days = daysRemaining(reference);
    if (days <= 0) return NvioChipVariant.error;
    if (days == 1) return NvioChipVariant.warning;
    return NvioChipVariant.experimental;
  }

  Map<String, dynamic> toFirestoreJson() {
    return {
      'title': title,
      'date': DateFormat('yyyy-MM-dd', 'en').format(dueDate),
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  static PlannerDeadlineModel fromFirestoreDoc(
    String id,
    Map<String, dynamic> data,
  ) {
    final parsedDate = DateTime.tryParse(data['date']?.toString() ?? '') ??
        DateTime.now();
    return PlannerDeadlineModel(
      id: id,
      title: data['title']?.toString() ?? '',
      dueDate: DateTime(parsedDate.year, parsedDate.month, parsedDate.day),
    );
  }
}
