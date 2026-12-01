/// Mock planner task displayed inside [TodayOverviewCard].
class PlannerTaskModel {
  const PlannerTaskModel({
    required this.id,
    required this.title,
    required this.durationLabel,
    this.isHighPriority = false,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String durationLabel;
  final bool isHighPriority;
  final bool isCompleted;
}
