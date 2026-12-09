/// Immutable model holding the user's daily check-in inputs and calculated
/// productivity score (0-100) returned by the FastAPI model.
class DailyCheckInModel {
  const DailyCheckInModel({
    required this.sleepHours,
    required this.plannedStudyHours,
    required this.phoneHoursYesterday,
    required this.stressLevel,
    this.focusLevel = 3,
    required this.score,
    this.level = 'medium',
  });

  final double sleepHours;
  final double plannedStudyHours;
  final double phoneHoursYesterday;
  final int stressLevel;
  final int focusLevel;
  final int score;
  final String level;

  static String levelForScore(int score) {
    if (score >= 70) return 'high';
    if (score >= 40) return 'medium';
    return 'low';
  }

  Map<String, dynamic> toFirestoreJson() {
    return {
      'sleepHours': sleepHours,
      'plannedStudyHours': plannedStudyHours,
      'phoneHours': phoneHoursYesterday,
      'stress': stressLevel,
      'focusLevel': focusLevel,
      'score': score,
      'level': level,
    };
  }

  static DailyCheckInModel? fromFirestoreJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    final rawScore = json['score'];
    if (rawScore is! num) return null;

    final sleep = (json['sleepHours'] as num?)?.toDouble() ?? 7.0;
    final study = (json['plannedStudyHours'] as num?)?.toDouble() ?? 4.0;
    final phone = (json['phoneHours'] as num?)?.toDouble() ?? 3.5;
    final stress = ((json['stress'] as num?)?.toInt() ?? 2).clamp(1, 5);
    final focus = ((json['focusLevel'] as num?)?.toInt() ?? 3).clamp(1, 5);
    final score = rawScore.round().clamp(0, 100);
    final level = json['level']?.toString() ?? levelForScore(score);

    return DailyCheckInModel(
      sleepHours: sleep,
      plannedStudyHours: study,
      phoneHoursYesterday: phone,
      stressLevel: stress,
      focusLevel: focus,
      score: score,
      level: level,
    );
  }
}
