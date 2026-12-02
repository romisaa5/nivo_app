import 'package:nivo/features/analytics/data/models/analytics_models.dart';

/// Realistic mock session analytics data powering [AnalyticsCubit] and charts.
class MockAnalyticsData {
  const MockAnalyticsData._();

  static const int unlockedSessions = 42;
  static const int lockedSessions = 14;
  static const int unlockThreshold = 20;
  static const int highConfidenceTarget = 40;

  static String startDateLabel(bool isAr) =>
      isAr ? '١٥ أكتوبر' : 'Oct 15';

  static List<AnalyticsInsight> topInsights() => const [
        AnalyticsInsight(
          id: 'ins_1',
          tone: InsightTone.pos,
          highlightAr: '4.4 / 5',
          highlightEn: '4.4 / 5',
          textAr: 'تركيزك في جلسات الصبح أعلى بشكل ملحوظ مع إنجاز 86% من الأهداف.',
          textEn: 'Your morning focus averages noticeably higher with an 86% goal rate.',
          sourceAr: 'من ١٦ جلسة صباحية',
          sourceEn: 'From 16 morning sessions',
        ),
        AnalyticsInsight(
          id: 'ins_2',
          tone: InsightTone.neg,
          highlightAr: '×2.3 تشتت',
          highlightEn: '2.3x distractions',
          textAr: 'لما الموبايل بيبقى جنبك، المشتتات بتتضاعف وتركيزك بينزل 0.9 نقطة.',
          textEn: 'Keeping your phone nearby more than doubles distractions and drops focus 0.9 pts.',
          sourceAr: 'تحليل ١٩ جلسة',
          sourceEn: 'Across 19 sessions',
        ),
        AnalyticsInsight(
          id: 'ins_3',
          tone: InsightTone.found,
          highlightAr: '30–59 د',
          highlightEn: '30–59 min',
          textAr: 'دي أنسب مدة بتحقق فيها توازن بين التركيز العالي والالتزام للآخر.',
          textEn: 'This duration gives you the highest combined focus and completion consistency.',
          sourceAr: 'أعلى عينة التزام 91%',
          sourceEn: '91% adherence peak',
        ),
        AnalyticsInsight(
          id: 'ins_4',
          tone: InsightTone.info,
          highlightAr: 'جلسات الليل',
          highlightEn: 'Late night',
          textAr: 'لسه سجل الليل فيه 3 جلسات بس — محتاج شوية كمان قبل ما نحكم.',
          textEn: 'Late-night sessions only have 3 logs so far — needs a bit more data first.',
          sourceAr: 'أقل من 5 جلسات',
          sourceEn: 'Under 5 sessions',
        ),
      ];

  static List<SessionPoint> trendPoints() => const [
        SessionPoint(index: 1, focus: 2.9, movingAvg: 2.9),
        SessionPoint(index: 2, focus: 3.3, movingAvg: 3.1),
        SessionPoint(index: 3, focus: 2.6, movingAvg: 3.0),
        SessionPoint(index: 4, focus: 3.5, movingAvg: 3.15),
        SessionPoint(index: 5, focus: 3.8, movingAvg: 3.32),
        SessionPoint(index: 6, focus: 3.1, movingAvg: 3.35),
        SessionPoint(index: 7, focus: 4.0, movingAvg: 3.52),
        SessionPoint(index: 8, focus: 3.7, movingAvg: 3.60),
        SessionPoint(index: 9, focus: 4.2, movingAvg: 3.75),
        SessionPoint(index: 10, focus: 3.9, movingAvg: 3.84),
        SessionPoint(index: 11, focus: 4.5, movingAvg: 4.02),
        SessionPoint(index: 12, focus: 4.3, movingAvg: 4.14),
      ];

  static List<AnalyticsInsight> trendInsights() => const [
        AnalyticsInsight(
          id: 'tr_1',
          tone: InsightTone.pos,
          highlightAr: '+0.9 نقطة',
          highlightEn: '+0.9 pts',
          textAr: 'متوسط تركيز آخر 10 جلسات زاد عن أول 10 جلسات بشكل مستقر.',
          textEn: 'Average focus in your last 10 sessions rose steadily compared to your first 10.',
          sourceAr: 'مقارنة الاتجاه العام',
          sourceEn: 'Moving-average trend',
        ),
      ];

  static List<PeriodComparisonStat> comparisons() => const [
        PeriodComparisonStat(
          labelKey: 'focus',
          earlierValue: '3.2',
          recentValue: '4.1',
          deltaAr: '+0.9',
          deltaEn: '+0.9',
          isPositive: true,
        ),
        PeriodComparisonStat(
          labelKey: 'goals',
          earlierValue: '62%',
          recentValue: '81%',
          deltaAr: '+19%',
          deltaEn: '+19%',
          isPositive: true,
        ),
        PeriodComparisonStat(
          labelKey: 'duration',
          earlierValue: '32m',
          recentValue: '44m',
          deltaAr: '+12m',
          deltaEn: '+12m',
          isPositive: true,
        ),
      ];

  static List<WeeklySessionBar> weeklyBars() => const [
        WeeklySessionBar(weekAr: 'أ١', weekEn: 'W1', count: 3),
        WeeklySessionBar(weekAr: 'أ٢', weekEn: 'W2', count: 4),
        WeeklySessionBar(weekAr: 'أ٣', weekEn: 'W3', count: 5),
        WeeklySessionBar(weekAr: 'أ٤', weekEn: 'W4', count: 4),
        WeeklySessionBar(weekAr: 'أ٥', weekEn: 'W5', count: 6),
        WeeklySessionBar(weekAr: 'أ٦', weekEn: 'W6', count: 5),
        WeeklySessionBar(weekAr: 'أ٧', weekEn: 'W7', count: 7),
        WeeklySessionBar(weekAr: 'أ٨', weekEn: 'W8', count: 8),
      ];

  static List<TimeOfDayStat> timePeriods() => const [
        TimeOfDayStat(
          titleAr: 'الصبح',
          titleEn: 'Morning',
          hoursAr: '٥ص–١٢ظ',
          hoursEn: '5am–12pm',
          sessionCount: 16,
          avgFocus: 4.4,
          goalRate: 0.86,
          isBest: true,
        ),
        TimeOfDayStat(
          titleAr: 'بعد الضهر',
          titleEn: 'Afternoon',
          hoursAr: '١٢ظ–٥م',
          hoursEn: '12pm–5pm',
          sessionCount: 12,
          avgFocus: 3.6,
          goalRate: 0.72,
        ),
        TimeOfDayStat(
          titleAr: 'المسا',
          titleEn: 'Evening',
          hoursAr: '٥م–٩م',
          hoursEn: '5pm–9pm',
          sessionCount: 11,
          avgFocus: 3.9,
          goalRate: 0.78,
        ),
        TimeOfDayStat(
          titleAr: 'بالليل',
          titleEn: 'Late Night',
          hoursAr: '٩م–٥ص',
          hoursEn: '9pm–5am',
          sessionCount: 3,
          avgFocus: 2.8,
          goalRate: 0.50,
        ),
      ];

  static List<AnalyticsInsight> timeInsights() => const [
        AnalyticsInsight(
          id: 'tm_1',
          tone: InsightTone.found,
          highlightAr: '٥ص–١٢ظ',
          highlightEn: '5am–12pm',
          textAr: 'تركيز الصبح بيديك فرق 0.8 نقطة عن جلسات بعد الضهر.',
          textEn: 'Morning study outperforms afternoon sessions by 0.8 focus points.',
          sourceAr: 'من ١٦ جلسة',
          sourceEn: 'From 16 sessions',
        ),
        AnalyticsInsight(
          id: 'tm_2',
          tone: InsightTone.info,
          highlightAr: '9م–5ص',
          highlightEn: '9pm–5am',
          textAr: 'الجلسات الليلية لسه تحت 5 جلسات فنتيجتها استرشادية فقط.',
          textEn: 'Late-night sessions have fewer than 5 logs and stay provisional.',
          sourceAr: 'عيّنة صغيرة (3)',
          sourceEn: 'Small sample (3)',
        ),
      ];

  static List<PlannedVsActualStat> plannedVsActual() => const [
        PlannedVsActualStat(
          plannedMinutes: 25,
          actualAverageMinutes: 24.5,
          adherenceRatio: 0.98,
        ),
        PlannedVsActualStat(
          plannedMinutes: 45,
          actualAverageMinutes: 42.0,
          adherenceRatio: 0.93,
        ),
        PlannedVsActualStat(
          plannedMinutes: 60,
          actualAverageMinutes: 49.0,
          adherenceRatio: 0.82,
        ),
        PlannedVsActualStat(
          plannedMinutes: 90,
          actualAverageMinutes: 61.0,
          adherenceRatio: 0.68,
        ),
      ];

  static List<DurationBucketStat> durationBuckets() => const [
        DurationBucketStat(
          labelAr: 'أقل من 30',
          labelEn: '< 30m',
          avgFocus: 4.1,
          goalPct: 84,
          sessionCount: 11,
        ),
        DurationBucketStat(
          labelAr: '30–59',
          labelEn: '30–59m',
          avgFocus: 4.3,
          goalPct: 88,
          sessionCount: 18,
        ),
        DurationBucketStat(
          labelAr: '60–89',
          labelEn: '60–89m',
          avgFocus: 3.5,
          goalPct: 71,
          sessionCount: 9,
        ),
        DurationBucketStat(
          labelAr: '90+',
          labelEn: '90+m',
          avgFocus: 2.9,
          goalPct: 55,
          sessionCount: 4,
        ),
      ];

  static List<AnalyticsInsight> durationInsights() => const [
        AnalyticsInsight(
          id: 'dur_1',
          tone: InsightTone.pos,
          highlightAr: '45 دقيقة',
          highlightEn: '45 mins',
          textAr: 'بتلتزم بـ 93% من وقت الجلسة وبتخلص 88% من أهدافك في الفئة دي.',
          textEn: 'You stick to 93% of planned time and hit 88% of goals in 30–59m blocks.',
          sourceAr: '18 جلسة مكتملة',
          sourceEn: '18 completed sessions',
        ),
        AnalyticsInsight(
          id: 'dur_2',
          tone: InsightTone.neg,
          highlightAr: '68% التزام',
          highlightEn: '68% adherence',
          textAr: 'الجلسات الطويلة (90 د) غالبًا بتتوقف بدري — تقسيمها لجلستين أنسب.',
          textEn: '90m blocks tend to end early — splitting into two blocks fits better.',
          sourceAr: 'المخطط مقابل الفعلي',
          sourceEn: 'Planned vs actual',
        ),
      ];

  static List<CorrelationFactorStat> correlationFactors() => const [
        CorrelationFactorStat(
          nameAr: 'الطاقة قبل الجلسة',
          nameEn: 'Pre-Session Energy',
          rValue: 0.64,
          noteAr: 'علاقة إيجابية قوية',
          noteEn: 'Strong positive link',
        ),
        CorrelationFactorStat(
          nameAr: 'التوتر',
          nameEn: 'Stress Level',
          rValue: -0.52,
          noteAr: 'كل ما زاد بيقل التركيز',
          noteEn: 'Higher stress lowers focus',
        ),
        CorrelationFactorStat(
          nameAr: 'ساعات النوم',
          nameEn: 'Sleep Hours',
          rValue: 0.48,
          noteAr: 'دعم متوسط للاستيعاب',
          noteEn: 'Moderate positive support',
        ),
        CorrelationFactorStat(
          nameAr: 'مرات التشتت',
          nameEn: 'Distraction Count',
          rValue: -0.71,
          noteAr: 'أقوى عامل مؤثر بالسلب',
          noteEn: 'Strongest negative factor',
        ),
        CorrelationFactorStat(
          nameAr: 'الاستراحات المتكررة',
          nameEn: 'Frequent Breaks',
          rValue: -0.34,
          noteAr: 'أثر خفيف على الاسترسال',
          noteEn: 'Mild dip in flow',
        ),
      ];

  static List<ConditionComparisonStat> conditionComparisons() => const [
        ConditionComparisonStat(
          titleAr: 'الموبايل',
          titleEn: 'Phone Location',
          leftLabelAr: 'جنبك',
          leftLabelEn: 'Nearby',
          leftMetricAr: '3.2 / 5',
          leftMetricEn: '3.2 / 5',
          leftSubAr: '3.4 تشتت/جلسة',
          leftSubEn: '3.4 distractions/session',
          rightLabelAr: 'بعيد عنك',
          rightLabelEn: 'Away',
          rightMetricAr: '4.3 / 5',
          rightMetricEn: '4.3 / 5',
          rightSubAr: '1.1 تشتت/جلسة',
          rightSubEn: '1.1 distractions/session',
          rightIsBetter: true,
        ),
        ConditionComparisonStat(
          titleAr: 'الكافيين',
          titleEn: 'Caffeine',
          leftLabelAr: 'شربت',
          leftLabelEn: 'Had Caffeine',
          leftMetricAr: '4.0 / 5',
          leftMetricEn: '4.0 / 5',
          leftSubAr: '15 جلسة',
          leftSubEn: '15 sessions',
          rightLabelAr: 'من غيرها',
          rightLabelEn: 'No Caffeine',
          rightMetricAr: '3.8 / 5',
          rightMetricEn: '3.8 / 5',
          rightSubAr: '27 جلسة',
          rightSubEn: '27 sessions',
          rightIsBetter: false,
        ),
        ConditionComparisonStat(
          titleAr: 'الجوع',
          titleEn: 'Hunger',
          leftLabelAr: 'جعان',
          leftLabelEn: 'Hungry',
          leftMetricAr: '3.1 / 5',
          leftMetricEn: '3.1 / 5',
          leftSubAr: '8 جلسات',
          leftSubEn: '8 sessions',
          rightLabelAr: 'شبعان',
          rightLabelEn: 'Full',
          rightMetricAr: '4.1 / 5',
          rightMetricEn: '4.1 / 5',
          rightSubAr: '34 جلسة',
          rightSubEn: '34 sessions',
          rightIsBetter: true,
        ),
      ];

  static List<AnalyticsInsight> focusInsights() => const [
        AnalyticsInsight(
          id: 'fac_1',
          tone: InsightTone.neg,
          highlightAr: 'r = -0.71',
          highlightEn: 'r = -0.71',
          textAr: 'إبعاد الموبايل ووجبة خفيفة قبل المذاكرة أكتر تغييرين مضمونين يرفعوا تركيزك.',
          textEn: 'Keeping your phone away and avoiding hungry study are your two biggest wins.',
          sourceAr: 'تحليل الارتباط',
          sourceEn: 'Correlation matrix',
        ),
      ];

  static List<DetectedPatternItem> detectedPatterns() => const [
        DetectedPatternItem(
          titleAr: 'حساسية لمشتتات الموبايل',
          titleEn: 'Phone-Proximity Distraction',
          detailAr: 'بيقترح خطوة إبعاد الموبايل بره الأوضة قبل ما تبدأ.',
          detailEn: 'Feeds action steps to keep your phone in another room.',
        ),
        DetectedPatternItem(
          titleAr: 'ذروة صباحية + مدة ٤٥ دقيقة',
          titleEn: 'Morning Peak & 45m Blocks',
          detailAr: 'بيوجّه طرق المذاكرة المقترحة لتقسيم المهام لجلسات مركّزة.',
          detailEn: 'Tailors study methods around 45-minute morning sprints.',
        ),
      ];
}
