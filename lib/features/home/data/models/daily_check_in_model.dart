/// Immutable model holding the user's daily check-in inputs and calculated
/// experimental productivity score (0-100).
class DailyCheckInModel {
  const DailyCheckInModel({
    required this.sleepHours,
    required this.plannedStudyHours,
    required this.phoneHoursYesterday,
    required this.stressLevel,
    this.focusLevel = 3,
    required this.score,
  });

  final double sleepHours;
  final double plannedStudyHours;
  final double phoneHoursYesterday;
  final int stressLevel;
  final int focusLevel;
  final int score;
}
