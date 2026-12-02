/// Read-only projection of a completed focus session shown in Today's Plan.
class PlannerCompletedSession {
  const PlannerCompletedSession({
    required this.id,
    required this.label,
    required this.durationMinutes,
  });

  final String id;
  final String label;
  final int durationMinutes;
}
