/// Daily check-in mood/state log entry for the 7-day trend chart.
class MoodDayEntry {
  const MoodDayEntry({
    required this.date,
    this.mood,
    this.energy,
    this.stress,
    this.mentalLoad,
  });

  final DateTime date;
  final int? mood;
  final int? energy;
  final int? stress;
  final int? mentalLoad;

  bool get isLogged => mood != null;
}
