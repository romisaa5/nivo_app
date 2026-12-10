import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';

/// Output bundle holding all calculated Analytics charts, comparisons,
/// correlations, and insights derived from real Firestore [FocusSessionRecord]s.
class AnalyticsComputedData {
  const AnalyticsComputedData({
    required this.sessionCount,
    required this.earliestDate,
    required this.topInsights,
    required this.trendPoints,
    required this.trendInsights,
    required this.comparisons,
    required this.weeklyBars,
    required this.timePeriods,
    required this.timeInsights,
    required this.plannedVsActual,
    required this.durationBuckets,
    required this.durationInsights,
    required this.correlationFactors,
    required this.conditionComparisons,
    required this.focusInsights,
    required this.detectedPatterns,
  });

  final int sessionCount;
  final DateTime? earliestDate;
  final List<AnalyticsInsight> topInsights;
  final List<SessionPoint> trendPoints;
  final List<AnalyticsInsight> trendInsights;
  final List<PeriodComparisonStat> comparisons;
  final List<WeeklySessionBar> weeklyBars;
  final List<TimeOfDayStat> timePeriods;
  final List<AnalyticsInsight> timeInsights;
  final List<PlannedVsActualStat> plannedVsActual;
  final List<DurationBucketStat> durationBuckets;
  final List<AnalyticsInsight> durationInsights;
  final List<CorrelationFactorStat> correlationFactors;
  final List<ConditionComparisonStat> conditionComparisons;
  final List<AnalyticsInsight> focusInsights;
  final List<DetectedPatternItem> detectedPatterns;

  String startDateLabel(bool isAr) {
    final d = earliestDate;
    if (d == null) return isAr ? 'اليوم' : 'Today';
    return DateFormat('d MMMM', isAr ? 'ar' : 'en').format(d);
  }
}

/// Computes real Analytics metrics and Pearson correlations directly from
/// user-recorded [FocusSessionRecord] documents in Cloud Firestore.
class AnalyticsCalculator {
  const AnalyticsCalculator._();

  static const int unlockThreshold = 20;
  static const int highConfidenceTarget = 40;

  static AnalyticsComputedData compute(List<FocusSessionRecord> allSessions) {
    final completed = allSessions.where((r) => !r.isAbandoned).toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));

    final sessionCount = completed.length;
    final earliestDate = completed.isNotEmpty ? completed.first.createdAt : null;

    final trendPoints = _buildTrendPoints(completed);
    final comparisons = _buildComparisons(completed);
    final weeklyBars = _buildWeeklyBars(completed);
    final timePeriods = _buildTimePeriods(completed);
    final plannedVsActual = _buildPlannedVsActual(completed);
    final durationBuckets = _buildDurationBuckets(completed);
    final correlationFactors = _buildCorrelationFactors(completed);
    final conditionComparisons = _buildConditionComparisons(completed);

    final trendInsights = _buildTrendInsights(comparisons, completed.length);
    final timeInsights = _buildTimeInsights(timePeriods);
    final durationInsights = _buildDurationInsights(
      durationBuckets,
      plannedVsActual,
    );
    final focusInsights = _buildFocusInsights(correlationFactors);
    final topInsights = _buildTopInsights(
      timePeriods: timePeriods,
      conditionComparisons: conditionComparisons,
      durationBuckets: durationBuckets,
      totalSessions: sessionCount,
    );
    final detectedPatterns = _buildDetectedPatterns(
      timePeriods: timePeriods,
      conditionComparisons: conditionComparisons,
      durationBuckets: durationBuckets,
    );

    return AnalyticsComputedData(
      sessionCount: sessionCount,
      earliestDate: earliestDate,
      topInsights: topInsights,
      trendPoints: trendPoints,
      trendInsights: trendInsights,
      comparisons: comparisons,
      weeklyBars: weeklyBars,
      timePeriods: timePeriods,
      timeInsights: timeInsights,
      plannedVsActual: plannedVsActual,
      durationBuckets: durationBuckets,
      durationInsights: durationInsights,
      correlationFactors: correlationFactors,
      conditionComparisons: conditionComparisons,
      focusInsights: focusInsights,
      detectedPatterns: detectedPatterns,
    );
  }

  static List<SessionPoint> _buildTrendPoints(List<FocusSessionRecord> sorted) {
    final withFocus = sorted.where((r) => r.focusRating != null).toList();
    final source = withFocus.length >= 2 ? withFocus : sorted;
    final points = <SessionPoint>[];

    for (int i = 0; i < source.length; i++) {
      final focus = (source[i].focusRating ?? 3).toDouble();
      final windowStart = math.max(0, i - 2);
      var sum = 0.0;
      for (int j = windowStart; j <= i; j++) {
        sum += (source[j].focusRating ?? 3).toDouble();
      }
      final movingAvg = sum / (i - windowStart + 1);
      points.add(SessionPoint(index: i + 1, focus: focus, movingAvg: movingAvg));
    }
    return points;
  }

  static List<PeriodComparisonStat> _buildComparisons(
    List<FocusSessionRecord> sorted,
  ) {
    if (sorted.length < 2) {
      return [
        PeriodComparisonStat(
          labelKey: 'focus',
          earlierValue: '-',
          recentValue: _avgFocus(sorted).toStringAsFixed(1),
          deltaAr: '٠',
          deltaEn: '0',
          isPositive: true,
        ),
        PeriodComparisonStat(
          labelKey: 'goals',
          earlierValue: '-',
          recentValue: '${_goalPct(sorted)}%',
          deltaAr: '٠%',
          deltaEn: '0%',
          isPositive: true,
        ),
        PeriodComparisonStat(
          labelKey: 'duration',
          earlierValue: '-',
          recentValue: '${_avgMinutes(sorted).round()}m',
          deltaAr: '٠ د',
          deltaEn: '0m',
          isPositive: true,
        ),
      ];
    }

    final splitCount = math.min(10, sorted.length ~/ 2);
    final recent = sorted.sublist(sorted.length - splitCount);
    final earlier = sorted.sublist(0, sorted.length - splitCount);

    final fEarly = _avgFocus(earlier);
    final fRec = _avgFocus(recent);
    final fDiff = fRec - fEarly;
    final fSign = fDiff >= 0 ? '+' : '';

    final gEarly = _goalPct(earlier);
    final gRec = _goalPct(recent);
    final gDiff = gRec - gEarly;
    final gSign = gDiff >= 0 ? '+' : '';

    final dEarly = _avgMinutes(earlier).round();
    final dRec = _avgMinutes(recent).round();
    final dDiff = dRec - dEarly;
    final dSign = dDiff >= 0 ? '+' : '';

    return [
      PeriodComparisonStat(
        labelKey: 'focus',
        earlierValue: fEarly.toStringAsFixed(1),
        recentValue: fRec.toStringAsFixed(1),
        deltaAr: '$fSign${fDiff.toStringAsFixed(1)}',
        deltaEn: '$fSign${fDiff.toStringAsFixed(1)}',
        isPositive: fDiff >= 0,
      ),
      PeriodComparisonStat(
        labelKey: 'goals',
        earlierValue: '$gEarly%',
        recentValue: '$gRec%',
        deltaAr: '$gSign$gDiff%',
        deltaEn: '$gSign$gDiff%',
        isPositive: gDiff >= 0,
      ),
      PeriodComparisonStat(
        labelKey: 'duration',
        earlierValue: '${dEarly}m',
        recentValue: '${dRec}m',
        deltaAr: '$dSign$dDiff د',
        deltaEn: '$dSign${dDiff}m',
        isPositive: dDiff >= 0,
      ),
    ];
  }

  static List<WeeklySessionBar> _buildWeeklyBars(
    List<FocusSessionRecord> sorted,
  ) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return List.generate(8, (idx) {
      final weekNum = idx + 1;
      final weeksAgo = 7 - idx;
      final endDay = today.subtract(Duration(days: weeksAgo * 7));
      final startDay = endDay.subtract(const Duration(days: 6));
      final count = sorted.where((r) {
        final d = DateTime(r.createdAt.year, r.createdAt.month, r.createdAt.day);
        return !d.isBefore(startDay) && !d.isAfter(endDay);
      }).length;
      return WeeklySessionBar(
        weekAr: 'أ$weekNum',
        weekEn: 'W$weekNum',
        count: count,
      );
    });
  }

  static List<TimeOfDayStat> _buildTimePeriods(
    List<FocusSessionRecord> sorted,
  ) {
    final morning = <FocusSessionRecord>[];
    final afternoon = <FocusSessionRecord>[];
    final evening = <FocusSessionRecord>[];
    final night = <FocusSessionRecord>[];

    for (final r in sorted) {
      final start = r.createdAt.subtract(Duration(seconds: r.actualSeconds));
      final h = start.hour;
      if (h >= 5 && h < 12) {
        morning.add(r);
      } else if (h >= 12 && h < 17) {
        afternoon.add(r);
      } else if (h >= 17 && h < 21) {
        evening.add(r);
      } else {
        night.add(r);
      }
    }

    final raw = [
      (
        titleAr: 'الصبح',
        titleEn: 'Morning',
        hoursAr: '٥ص–١٢ظ',
        hoursEn: '5am–12pm',
        list: morning,
      ),
      (
        titleAr: 'بعد الضهر',
        titleEn: 'Afternoon',
        hoursAr: '١٢ظ–٥م',
        hoursEn: '12pm–5pm',
        list: afternoon,
      ),
      (
        titleAr: 'المسا',
        titleEn: 'Evening',
        hoursAr: '٥م–٩م',
        hoursEn: '5pm–9pm',
        list: evening,
      ),
      (
        titleAr: 'بالليل',
        titleEn: 'Late Night',
        hoursAr: '٩م–٥ص',
        hoursEn: '9pm–5am',
        list: night,
      ),
    ];

    var bestIdx = -1;
    var bestScore = -1.0;
    for (int i = 0; i < raw.length; i++) {
      final list = raw[i].list;
      if (list.length >= 5) {
        final avg = _avgFocus(list);
        if (avg > bestScore) {
          bestScore = avg;
          bestIdx = i;
        }
      }
    }
    if (bestIdx == -1) {
      for (int i = 0; i < raw.length; i++) {
        if (raw[i].list.isNotEmpty) {
          final avg = _avgFocus(raw[i].list);
          if (avg > bestScore) {
            bestScore = avg;
            bestIdx = i;
          }
        }
      }
    }

    return [
      for (int i = 0; i < raw.length; i++)
        TimeOfDayStat(
          titleAr: raw[i].titleAr,
          titleEn: raw[i].titleEn,
          hoursAr: raw[i].hoursAr,
          hoursEn: raw[i].hoursEn,
          sessionCount: raw[i].list.length,
          avgFocus: raw[i].list.isEmpty ? 0.0 : _avgFocus(raw[i].list),
          goalRate: raw[i].list.isEmpty ? 0.0 : (_goalPct(raw[i].list) / 100.0),
          isBest: i == bestIdx,
        ),
    ];
  }

  static List<PlannedVsActualStat> _buildPlannedVsActual(
    List<FocusSessionRecord> sorted,
  ) {
    const targets = [25, 45, 60, 90];
    return [
      for (final mins in targets)
        () {
          final matches = sorted
              .where((r) => (r.plannedSeconds / 60).round() == mins)
              .toList();
          if (matches.isEmpty) {
            return PlannedVsActualStat(
              plannedMinutes: mins,
              actualAverageMinutes: 0,
              adherenceRatio: 0,
            );
          }
          final avgActual = _avgMinutes(matches);
          return PlannedVsActualStat(
            plannedMinutes: mins,
            actualAverageMinutes: avgActual,
            adherenceRatio: (avgActual / mins).clamp(0.0, 1.0),
          );
        }(),
    ];
  }

  static List<DurationBucketStat> _buildDurationBuckets(
    List<FocusSessionRecord> sorted,
  ) {
    final b1 = <FocusSessionRecord>[];
    final b2 = <FocusSessionRecord>[];
    final b3 = <FocusSessionRecord>[];
    final b4 = <FocusSessionRecord>[];

    for (final r in sorted) {
      final mins = r.actualSeconds / 60.0;
      if (mins < 30) {
        b1.add(r);
      } else if (mins < 60) {
        b2.add(r);
      } else if (mins < 90) {
        b3.add(r);
      } else {
        b4.add(r);
      }
    }

    return [
      DurationBucketStat(
        labelAr: 'أقل من 30',
        labelEn: '< 30m',
        avgFocus: b1.isEmpty ? 0 : _avgFocus(b1),
        goalPct: _goalPct(b1),
        sessionCount: b1.length,
      ),
      DurationBucketStat(
        labelAr: '30–59',
        labelEn: '30–59m',
        avgFocus: b2.isEmpty ? 0 : _avgFocus(b2),
        goalPct: _goalPct(b2),
        sessionCount: b2.length,
      ),
      DurationBucketStat(
        labelAr: '60–89',
        labelEn: '60–89m',
        avgFocus: b3.isEmpty ? 0 : _avgFocus(b3),
        goalPct: _goalPct(b3),
        sessionCount: b3.length,
      ),
      DurationBucketStat(
        labelAr: '90+',
        labelEn: '90+m',
        avgFocus: b4.isEmpty ? 0 : _avgFocus(b4),
        goalPct: _goalPct(b4),
        sessionCount: b4.length,
      ),
    ];
  }

  static List<CorrelationFactorStat> _buildCorrelationFactors(
    List<FocusSessionRecord> sorted,
  ) {
    final rated = sorted.where((r) => r.focusRating != null).toList();
    final ys = rated.map((r) => r.focusRating!.toDouble()).toList();

    final rEnergy = _pearson(
      rated.map((r) => r.energyLevel.toDouble()).toList(),
      ys,
    );
    final rStress = _pearson(
      rated.map((r) => r.stressLevel.toDouble()).toList(),
      ys,
    );
    final rDistractions = _pearson(
      rated.map((r) => _distractionMidpoint(r.distractionsBucket)).toList(),
      ys,
    );
    final rBreaks = _pearson(
      rated.map((r) => _breaksMidpoint(r.breaksBucket)).toList(),
      ys,
    );

    return [
      CorrelationFactorStat(
        nameAr: 'الطاقة قبل الجلسة',
        nameEn: 'Pre-Session Energy',
        rValue: rEnergy,
        noteAr: _describeCorrelation(rEnergy, true),
        noteEn: _describeCorrelation(rEnergy, false),
      ),
      CorrelationFactorStat(
        nameAr: 'التوتر',
        nameEn: 'Stress Level',
        rValue: rStress,
        noteAr: _describeCorrelation(rStress, true),
        noteEn: _describeCorrelation(rStress, false),
      ),
      CorrelationFactorStat(
        nameAr: 'مرات التشتت',
        nameEn: 'Distraction Count',
        rValue: rDistractions,
        noteAr: _describeCorrelation(rDistractions, true),
        noteEn: _describeCorrelation(rDistractions, false),
      ),
      CorrelationFactorStat(
        nameAr: 'الاستراحات المتكررة',
        nameEn: 'Frequent Breaks',
        rValue: rBreaks,
        noteAr: _describeCorrelation(rBreaks, true),
        noteEn: _describeCorrelation(rBreaks, false),
      ),
    ];
  }

  static List<ConditionComparisonStat> _buildConditionComparisons(
    List<FocusSessionRecord> sorted,
  ) {
    final nearby =
        sorted.where((r) => r.phoneLocation == PhoneLocation.nearby).toList();
    final away =
        sorted.where((r) => r.phoneLocation == PhoneLocation.away).toList();

    final caffYes =
        sorted.where((r) => r.caffeineStatus == CaffeineStatus.hadSome).toList();
    final caffNo =
        sorted.where((r) => r.caffeineStatus == CaffeineStatus.none).toList();

    final hungry =
        sorted.where((r) => r.hungerStatus == HungerStatus.hungry).toList();
    final full =
        sorted.where((r) => r.hungerStatus == HungerStatus.full).toList();

    final nearbyAvg = _avgFocus(nearby);
    final awayAvg = _avgFocus(away);
    final nearbyDist = _avgDistractions(nearby);
    final awayDist = _avgDistractions(away);

    final caffYesAvg = _avgFocus(caffYes);
    final caffNoAvg = _avgFocus(caffNo);

    final hungryAvg = _avgFocus(hungry);
    final fullAvg = _avgFocus(full);

    return [
      ConditionComparisonStat(
        titleAr: 'الموبايل',
        titleEn: 'Phone Location',
        leftLabelAr: 'جنبك',
        leftLabelEn: 'Nearby',
        leftMetricAr: nearby.isEmpty ? '-' : '${nearbyAvg.toStringAsFixed(1)} / 5',
        leftMetricEn: nearby.isEmpty ? '-' : '${nearbyAvg.toStringAsFixed(1)} / 5',
        leftSubAr: '${nearbyDist.toStringAsFixed(1)} تشتت/جلسة',
        leftSubEn: '${nearbyDist.toStringAsFixed(1)} distractions/session',
        rightLabelAr: 'بعيد عنك',
        rightLabelEn: 'Away',
        rightMetricAr: away.isEmpty ? '-' : '${awayAvg.toStringAsFixed(1)} / 5',
        rightMetricEn: away.isEmpty ? '-' : '${awayAvg.toStringAsFixed(1)} / 5',
        rightSubAr: '${awayDist.toStringAsFixed(1)} تشتت/جلسة',
        rightSubEn: '${awayDist.toStringAsFixed(1)} distractions/session',
        rightIsBetter: awayAvg >= nearbyAvg,
      ),
      ConditionComparisonStat(
        titleAr: 'الكافيين',
        titleEn: 'Caffeine',
        leftLabelAr: 'شربت',
        leftLabelEn: 'Had Caffeine',
        leftMetricAr: caffYes.isEmpty ? '-' : '${caffYesAvg.toStringAsFixed(1)} / 5',
        leftMetricEn: caffYes.isEmpty ? '-' : '${caffYesAvg.toStringAsFixed(1)} / 5',
        leftSubAr: '${caffYes.length} جلسة',
        leftSubEn: '${caffYes.length} sessions',
        rightLabelAr: 'من غيرها',
        rightLabelEn: 'No Caffeine',
        rightMetricAr: caffNo.isEmpty ? '-' : '${caffNoAvg.toStringAsFixed(1)} / 5',
        rightMetricEn: caffNo.isEmpty ? '-' : '${caffNoAvg.toStringAsFixed(1)} / 5',
        rightSubAr: '${caffNo.length} جلسة',
        rightSubEn: '${caffNo.length} sessions',
        rightIsBetter: caffNoAvg >= caffYesAvg,
      ),
      ConditionComparisonStat(
        titleAr: 'الجوع',
        titleEn: 'Hunger',
        leftLabelAr: 'جعان',
        leftLabelEn: 'Hungry',
        leftMetricAr: hungry.isEmpty ? '-' : '${hungryAvg.toStringAsFixed(1)} / 5',
        leftMetricEn: hungry.isEmpty ? '-' : '${hungryAvg.toStringAsFixed(1)} / 5',
        leftSubAr: '${hungry.length} جلسة',
        leftSubEn: '${hungry.length} sessions',
        rightLabelAr: 'شبعان',
        rightLabelEn: 'Full',
        rightMetricAr: full.isEmpty ? '-' : '${fullAvg.toStringAsFixed(1)} / 5',
        rightMetricEn: full.isEmpty ? '-' : '${fullAvg.toStringAsFixed(1)} / 5',
        rightSubAr: '${full.length} جلسة',
        rightSubEn: '${full.length} sessions',
        rightIsBetter: fullAvg >= hungryAvg,
      ),
    ];
  }

  static List<AnalyticsInsight> _buildTrendInsights(
    List<PeriodComparisonStat> comparisons,
    int count,
  ) {
    if (count < 2) return const [];
    final focusComp = comparisons.first;
    return [
      AnalyticsInsight(
        id: 'tr_1',
        tone: focusComp.isPositive ? InsightTone.pos : InsightTone.neg,
        highlightAr: '${focusComp.deltaAr} نقطة',
        highlightEn: '${focusComp.deltaEn} pts',
        textAr: focusComp.isPositive
            ? 'متوسط تركيز جلساتك الأخيرة اتحسّن مقارنة ببدايتك.'
            : 'متوسط تركيز جلساتك الأخيرة قلّ شوية عن الجلسات الأقدم.',
        textEn: focusComp.isPositive
            ? 'Recent session focus improved compared to your earlier sessions.'
            : 'Recent session focus dipped slightly compared to earlier sessions.',
        sourceAr: 'من $count جلسة مكتملة',
        sourceEn: 'From $count completed sessions',
      ),
    ];
  }

  static List<AnalyticsInsight> _buildTimeInsights(List<TimeOfDayStat> periods) {
    final insights = <AnalyticsInsight>[];
    final bestList = periods.where((p) => p.isBest && p.sessionCount > 0).toList();
    if (bestList.isNotEmpty) {
      final best = bestList.first;
      insights.add(
        AnalyticsInsight(
          id: 'tm_1',
          tone: InsightTone.found,
          highlightAr: best.hoursAr,
          highlightEn: best.hoursEn,
          textAr: 'أعلى متوسط تركيز عندك في فترة ${best.titleAr} (${best.avgFocus.toStringAsFixed(1)}/5).',
          textEn: 'Highest average focus in ${best.titleEn} (${best.avgFocus.toStringAsFixed(1)}/5).',
          sourceAr: 'من ${best.sessionCount} جلسة',
          sourceEn: 'From ${best.sessionCount} sessions',
        ),
      );
    }

    final smallPeriods =
        periods.where((p) => p.sessionCount > 0 && p.hasLowSample).toList();
    if (smallPeriods.isNotEmpty) {
      final low = smallPeriods.first;
      insights.add(
        AnalyticsInsight(
          id: 'tm_2',
          tone: InsightTone.info,
          highlightAr: low.titleAr,
          highlightEn: low.titleEn,
          textAr: 'الفترة دي فيها ${low.sessionCount} جلسات بس — محتاجة بيانات أكتر قبل الحكم.',
          textEn: 'Only ${low.sessionCount} logs here so far — needs more data before drawing firm conclusions.',
          sourceAr: 'عينة صغيرة (${low.sessionCount})',
          sourceEn: 'Small sample (${low.sessionCount})',
        ),
      );
    }
    return insights;
  }

  static List<AnalyticsInsight> _buildDurationInsights(
    List<DurationBucketStat> buckets,
    List<PlannedVsActualStat> planned,
  ) {
    final populated = buckets.where((b) => b.sessionCount > 0).toList();
    if (populated.isEmpty) return const [];
    populated.sort((a, b) => b.avgFocus.compareTo(a.avgFocus));
    final best = populated.first;
    return [
      AnalyticsInsight(
        id: 'dur_1',
        tone: InsightTone.pos,
        highlightAr: best.labelAr,
        highlightEn: best.labelEn,
        textAr: 'دي أكتر مدة بتحقق فيها تركيز (${best.avgFocus.toStringAsFixed(1)}/5) وإنجاز أهداف (${best.goalPct}%).',
        textEn: 'This duration shows your strongest focus (${best.avgFocus.toStringAsFixed(1)}/5) and ${best.goalPct}% goal completion.',
        sourceAr: '${best.sessionCount} جلسة مكتملة',
        sourceEn: '${best.sessionCount} completed sessions',
      ),
    ];
  }

  static List<AnalyticsInsight> _buildFocusInsights(
    List<CorrelationFactorStat> factors,
  ) {
    final active = factors.where((f) => f.rValue.abs() >= 0.2).toList()
      ..sort((a, b) => b.rValue.abs().compareTo(a.rValue.abs()));
    if (active.isEmpty) return const [];
    final top = active.first;
    return [
      AnalyticsInsight(
        id: 'fac_1',
        tone: top.rValue >= 0 ? InsightTone.pos : InsightTone.neg,
        highlightAr: 'r = ${top.rValue.toStringAsFixed(2)}',
        highlightEn: 'r = ${top.rValue.toStringAsFixed(2)}',
        textAr: 'أقوى عامل مرتبط بتركيزك حاليًا هو ${top.nameAr}.',
        textEn: '${top.nameEn} currently shows the strongest link with your focus.',
        sourceAr: 'تحليل الارتباط',
        sourceEn: 'Pearson correlation',
      ),
    ];
  }

  static List<AnalyticsInsight> _buildTopInsights({
    required List<TimeOfDayStat> timePeriods,
    required List<ConditionComparisonStat> conditionComparisons,
    required List<DurationBucketStat> durationBuckets,
    required int totalSessions,
  }) {
    if (totalSessions == 0) return const [];
    final list = <AnalyticsInsight>[];
    list.addAll(_buildTimeInsights(timePeriods).take(1));

    final phoneStat = conditionComparisons.first;
    if (phoneStat.leftMetricEn != '-' && phoneStat.rightMetricEn != '-') {
      list.add(
        AnalyticsInsight(
          id: 'ins_phone',
          tone: phoneStat.rightIsBetter ? InsightTone.pos : InsightTone.info,
          highlightAr: phoneStat.rightMetricAr,
          highlightEn: phoneStat.rightMetricEn,
          textAr: 'الفرق بين إبعاد الموبايل (${phoneStat.rightMetricAr}) ووجوده جنبك (${phoneStat.leftMetricAr}).',
          textEn: 'Focus with phone away (${phoneStat.rightMetricEn}) vs nearby (${phoneStat.leftMetricEn}).',
          sourceAr: 'مقارنة الموبايل',
          sourceEn: 'Phone comparison',
        ),
      );
    }

    final dur = _buildDurationInsights(durationBuckets, const []);
    if (dur.isNotEmpty) list.add(dur.first);
    return list;
  }

  static List<DetectedPatternItem> _buildDetectedPatterns({
    required List<TimeOfDayStat> timePeriods,
    required List<ConditionComparisonStat> conditionComparisons,
    required List<DurationBucketStat> durationBuckets,
  }) {
    final patterns = <DetectedPatternItem>[];
    final phoneStat = conditionComparisons.first;
    if (phoneStat.rightIsBetter && phoneStat.leftMetricEn != '-') {
      patterns.add(
        const DetectedPatternItem(
          titleAr: 'حساسية لمشتتات الموبايل',
          titleEn: 'Phone-Proximity Impact',
          detailAr: 'بياناتك بتوضح إن إبعاد الموبايل بيقلل المشتتات ويرفع التركيز.',
          detailEn: 'Your sessions show higher focus when your phone is placed away.',
        ),
      );
    }

    final bestTime = timePeriods.where((p) => p.isBest && p.sessionCount > 0);
    if (bestTime.isNotEmpty) {
      final bt = bestTime.first;
      patterns.add(
        DetectedPatternItem(
          titleAr: 'أفضل وقت: ${bt.titleAr}',
          titleEn: 'Peak Window: ${bt.titleEn}',
          detailAr: 'متوسط تركيزك ${bt.avgFocus.toStringAsFixed(1)}/5 في الفترة دي.',
          detailEn: 'Average focus reaches ${bt.avgFocus.toStringAsFixed(1)}/5 during this window.',
        ),
      );
    }

    final populatedBuckets =
        durationBuckets.where((b) => b.sessionCount > 0).toList()
          ..sort((a, b) => b.avgFocus.compareTo(a.avgFocus));
    if (populatedBuckets.isNotEmpty) {
      final b = populatedBuckets.first;
      patterns.add(
        DetectedPatternItem(
          titleAr: 'المدة الأنسب: ${b.labelAr}',
          titleEn: 'Optimal Block: ${b.labelEn}',
          detailAr: 'نسبة تحقيق الأهداف وصلت لـ ${b.goalPct}%.',
          detailEn: 'Goal completion reaches ${b.goalPct}% in this duration range.',
        ),
      );
    }

    return patterns;
  }

  static double _avgFocus(List<FocusSessionRecord> list) {
    final rated = list.where((r) => r.focusRating != null).toList();
    if (rated.isEmpty) return 0.0;
    return rated.fold<int>(0, (s, r) => s + r.focusRating!) / rated.length;
  }

  static int _goalPct(List<FocusSessionRecord> list) {
    final withGoal = list.where((r) => r.goalOutcome != null).toList();
    if (withGoal.isEmpty) return 0;
    final met = withGoal.where((r) => r.goalOutcome == GoalOutcome.met).length;
    return ((met / withGoal.length) * 100).round();
  }

  static double _avgMinutes(List<FocusSessionRecord> list) {
    if (list.isEmpty) return 0.0;
    return list.fold<int>(0, (s, r) => s + r.actualSeconds) / 60.0 / list.length;
  }

  static double _avgDistractions(List<FocusSessionRecord> list) {
    if (list.isEmpty) return 0.0;
    return list.fold<double>(
          0.0,
          (s, r) => s + _distractionMidpoint(r.distractionsBucket),
        ) /
        list.length;
  }

  static double _distractionMidpoint(DistractionsBucket? bucket) =>
      switch (bucket) {
        DistractionsBucket.zero || null => 0.0,
        DistractionsBucket.oneToTwo => 1.5,
        DistractionsBucket.threeToFive => 4.0,
        DistractionsBucket.sixPlus => 7.0,
      };

  static double _breaksMidpoint(BreaksBucket? bucket) => switch (bucket) {
        BreaksBucket.zero || null => 0.0,
        BreaksBucket.one => 1.0,
        BreaksBucket.two => 2.0,
        BreaksBucket.threePlus => 3.5,
      };

  static double _pearson(List<double> xs, List<double> ys) {
    final n = math.min(xs.length, ys.length);
    if (n < 3) return 0.0;
    final meanX = xs.take(n).reduce((a, b) => a + b) / n;
    final meanY = ys.take(n).reduce((a, b) => a + b) / n;
    var num = 0.0;
    var denX = 0.0;
    var denY = 0.0;
    for (int i = 0; i < n; i++) {
      final dx = xs[i] - meanX;
      final dy = ys[i] - meanY;
      num += dx * dy;
      denX += dx * dx;
      denY += dy * dy;
    }
    final denom = math.sqrt(denX * denY);
    if (denom <= 1e-9) return 0.0;
    return (num / denom).clamp(-1.0, 1.0);
  }

  static String _describeCorrelation(double r, bool isAr) {
    final absR = r.abs();
    if (absR < 0.2) {
      return isAr ? 'علاقة ضعيفة حاليًا' : 'Weak link so far';
    }
    if (r > 0) {
      return absR >= 0.5
          ? (isAr ? 'علاقة إيجابية قوية' : 'Strong positive link')
          : (isAr ? 'علاقة إيجابية متوسطة' : 'Moderate positive link');
    }
    return absR >= 0.5
        ? (isAr ? 'كل ما زاد بيقل التركيز' : 'Higher values lower focus')
        : (isAr ? 'تأثير سلبي خفيف' : 'Mild negative dip');
  }
}
