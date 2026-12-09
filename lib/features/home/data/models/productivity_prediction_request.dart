/// Exact FastAPI `PredictionRequest` payload from openapi.json.
class ProductivityPredictionRequest {
  const ProductivityPredictionRequest({
    required this.sleepHours,
    required this.studyHoursPerDay,
    required this.stressLevel,
    required this.phoneUsageHours,
    required this.focusLevel1To5,
  });

  final double sleepHours;
  final double studyHoursPerDay;
  final int stressLevel;
  final double phoneUsageHours;
  final int focusLevel1To5;

  Map<String, dynamic> toJson() {
    return {
      'sleep_hours': sleepHours.clamp(0.0, 24.0),
      'study_hours_per_day': studyHoursPerDay.clamp(0.0, 24.0),
      'stress_level': stressLevel.clamp(1, 5),
      'phone_usage_hours': phoneUsageHours.clamp(0.0, 24.0),
      'focus_level_1_5': focusLevel1To5.clamp(1, 5),
    };
  }
}
