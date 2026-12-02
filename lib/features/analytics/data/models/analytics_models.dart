/// Active sub-tab in [PersonalAnalyticsView].
enum AnalyticsTab { trend, time, dur, fac }

/// Semantic border/accent tone for reusable [InsightBannerTile].
enum InsightTone { pos, neg, found, info }

/// Bilingual insight banner model with optional bold highlight number.
class AnalyticsInsight {
  const AnalyticsInsight({
    required this.id,
    required this.tone,
    required this.highlightAr,
    required this.highlightEn,
    required this.textAr,
    required this.textEn,
    required this.sourceAr,
    required this.sourceEn,
  });

  final String id;
  final InsightTone tone;
  final String highlightAr;
  final String highlightEn;
  final String textAr;
  final String textEn;
  final String sourceAr;
  final String sourceEn;

  String highlight(bool isAr) => isAr ? highlightAr : highlightEn;
  String text(bool isAr) => isAr ? textAr : textEn;
  String source(bool isAr) => isAr ? sourceAr : sourceEn;
}

/// Session focus scatter point paired with smoothed moving average.
class SessionPoint {
  const SessionPoint({
    required this.index,
    required this.focus,
    required this.movingAvg,
  });

  final int index;
  final double focus;
  final double movingAvg;
}

/// Earlier vs Recent-10 comparison column model.
class PeriodComparisonStat {
  const PeriodComparisonStat({
    required this.labelKey,
    required this.earlierValue,
    required this.recentValue,
    required this.deltaAr,
    required this.deltaEn,
    required this.isPositive,
  });

  final String labelKey;
  final String earlierValue;
  final String recentValue;
  final String deltaAr;
  final String deltaEn;
  final bool isPositive;

  String delta(bool isAr) => isAr ? deltaAr : deltaEn;
}

/// Weekly count bar in the 8-week chart.
class WeeklySessionBar {
  const WeeklySessionBar({
    required this.weekAr,
    required this.weekEn,
    required this.count,
  });

  final String weekAr;
  final String weekEn;
  final int count;

  String label(bool isAr) => isAr ? weekAr : weekEn;
}

/// Performance statistics for one period of the day.
class TimeOfDayStat {
  const TimeOfDayStat({
    required this.titleAr,
    required this.titleEn,
    required this.hoursAr,
    required this.hoursEn,
    required this.sessionCount,
    required this.avgFocus,
    required this.goalRate,
    this.isBest = false,
  });

  final String titleAr;
  final String titleEn;
  final String hoursAr;
  final String hoursEn;
  final int sessionCount;
  final double avgFocus;
  final double goalRate;
  final bool isBest;

  bool get hasLowSample => sessionCount < 5;
  String title(bool isAr) => isAr ? titleAr : titleEn;
  String hours(bool isAr) => isAr ? hoursAr : hoursEn;
}

/// Planned vs actual average session length row.
class PlannedVsActualStat {
  const PlannedVsActualStat({
    required this.plannedMinutes,
    required this.actualAverageMinutes,
    required this.adherenceRatio,
  });

  final int plannedMinutes;
  final double actualAverageMinutes;
  final double adherenceRatio;
}

/// Duration bucket showing focus rating and goal % side-by-side.
class DurationBucketStat {
  const DurationBucketStat({
    required this.labelAr,
    required this.labelEn,
    required this.avgFocus,
    required this.goalPct,
    required this.sessionCount,
  });

  final String labelAr;
  final String labelEn;
  final double avgFocus;
  final int goalPct;
  final int sessionCount;

  String label(bool isAr) => isAr ? labelAr : labelEn;
}

/// Correlation factor strength (`r` from -1.0 to +1.0).
class CorrelationFactorStat {
  const CorrelationFactorStat({
    required this.nameAr,
    required this.nameEn,
    required this.rValue,
    required this.noteAr,
    required this.noteEn,
  });

  final String nameAr;
  final String nameEn;
  final double rValue;
  final String noteAr;
  final String noteEn;

  String name(bool isAr) => isAr ? nameAr : nameEn;
  String note(bool isAr) => isAr ? noteAr : noteEn;
}

/// Two-condition comparison card (Phone, Caffeine, Hunger).
class ConditionComparisonStat {
  const ConditionComparisonStat({
    required this.titleAr,
    required this.titleEn,
    required this.leftLabelAr,
    required this.leftLabelEn,
    required this.leftMetricAr,
    required this.leftMetricEn,
    required this.leftSubAr,
    required this.leftSubEn,
    required this.rightLabelAr,
    required this.rightLabelEn,
    required this.rightMetricAr,
    required this.rightMetricEn,
    required this.rightSubAr,
    required this.rightSubEn,
    required this.rightIsBetter,
  });

  final String titleAr;
  final String titleEn;
  final String leftLabelAr;
  final String leftLabelEn;
  final String leftMetricAr;
  final String leftMetricEn;
  final String leftSubAr;
  final String leftSubEn;
  final String rightLabelAr;
  final String rightLabelEn;
  final String rightMetricAr;
  final String rightMetricEn;
  final String rightSubAr;
  final String rightSubEn;
  final bool rightIsBetter;

  String title(bool isAr) => isAr ? titleAr : titleEn;
  String leftLabel(bool isAr) => isAr ? leftLabelAr : leftLabelEn;
  String leftMetric(bool isAr) => isAr ? leftMetricAr : leftMetricEn;
  String leftSub(bool isAr) => isAr ? leftSubAr : leftSubEn;
  String rightLabel(bool isAr) => isAr ? rightLabelAr : rightLabelEn;
  String rightMetric(bool isAr) => isAr ? rightMetricAr : rightMetricEn;
  String rightSub(bool isAr) => isAr ? rightSubAr : rightSubEn;
}

/// Pattern entry linking detected Analytics insights to Recommendations.
class DetectedPatternItem {
  const DetectedPatternItem({
    required this.titleAr,
    required this.titleEn,
    required this.detailAr,
    required this.detailEn,
  });

  final String titleAr;
  final String titleEn;
  final String detailAr;
  final String detailEn;

  String title(bool isAr) => isAr ? titleAr : titleEn;
  String detail(bool isAr) => isAr ? detailAr : detailEn;
}
