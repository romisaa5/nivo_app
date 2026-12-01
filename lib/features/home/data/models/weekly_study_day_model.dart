/// Single day study duration entry for [WeeklyStudyChartCard].
class WeeklyStudyDayModel {
  const WeeklyStudyDayModel({
    required this.dayLabel,
    required this.minutes,
    this.isToday = false,
  });

  final String dayLabel;
  final int minutes;
  final bool isToday;
}
