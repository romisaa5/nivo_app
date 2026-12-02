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
}
