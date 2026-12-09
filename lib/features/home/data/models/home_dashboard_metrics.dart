import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/home/data/models/planner_task_model.dart';
import 'package:nivo/features/home/data/models/recommendation_model.dart';
import 'package:nivo/features/home/data/models/study_session_model.dart';
import 'package:nivo/features/home/data/models/weekly_study_day_model.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_state.dart';
import 'package:nivo/generated/l10n.dart';

/// Live Home Dashboard metrics computed from Firestore-backed Focus Sessions,
/// Planner tasks/deadlines, and Growth priority areas.
class HomeDashboardMetrics {
  const HomeDashboardMetrics({
    required this.todayTasks,
    required this.priorityLabels,
    required this.completedSessionsToday,
    required this.nearestDeadlineTitle,
    required this.nearestDeadlineDaysLeft,
    required this.weeklySessionsCount,
    required this.weeklyStudyTotalMinutes,
    required this.goalsAchieved,
    required this.goalsTotal,
    required this.avgFocus,
    required this.completedTotalSessions,
    required this.unlockTargetSessions,
    required this.weeklyDays,
    required this.recentSessions,
    required this.recommendations,
    this.unlockedInsight,
  });

  final List<PlannerTaskModel> todayTasks;
  final List<String> priorityLabels;
  final int completedSessionsToday;
  final String nearestDeadlineTitle;
  final int nearestDeadlineDaysLeft;
  final int weeklySessionsCount;
  final int weeklyStudyTotalMinutes;
  final int goalsAchieved;
  final int goalsTotal;
  final double avgFocus;
  final int completedTotalSessions;
  final int unlockTargetSessions;
  final List<WeeklyStudyDayModel> weeklyDays;
  final List<StudySessionModel> recentSessions;
  final List<RecommendationModel> recommendations;
  final String? unlockedInsight;

  static DateTime _dayOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  factory HomeDashboardMetrics.compute({
    required List<FocusSessionRecord> sessions,
    required PlannerState planner,
    required List<LifeAreaId> priorityAreas,
    required S s,
    required bool isArabic,
  }) {
    final now = DateTime.now();
    final today = _dayOnly(now);
    final weekCutoff = today.subtract(const Duration(days: 6));

    // Today's Planner tasks (incomplete first) mapped for Home preview card.
    final sortedPlannerTasks = List<PlannerItemModel>.from(planner.todayTasks)
      ..sort((a, b) {
        if (a.isDone != b.isDone) return a.isDone ? 1 : -1;
        if (a.isImportant != b.isImportant) return a.isImportant ? -1 : 1;
        return 0;
      });

    final todayTasks = sortedPlannerTasks
        .map(
          (t) => PlannerTaskModel(
            id: t.id,
            title: t.title,
            durationLabel: isArabic
                ? '${t.durationMinutes} د'
                : '${t.durationMinutes}m',
            isHighPriority: t.isImportant,
            isCompleted: t.isDone,
          ),
        )
        .toList();

    final priorityLabels =
        priorityAreas.map((id) => id.title(s)).toList();

    // Deadlines (upcoming only; hide when none scheduled).
    final upcomingDeadlines = planner.sortedDeadlines
        .where((d) => d.daysRemaining(now) >= 0)
        .toList();
    final nearestDeadlineTitle =
        upcomingDeadlines.isNotEmpty ? upcomingDeadlines.first.title : '';
    final nearestDeadlineDaysLeft = upcomingDeadlines.isNotEmpty
        ? upcomingDeadlines.first.daysRemaining(now)
        : 0;

    // Session metrics.
    final completedRecords = sessions.where((r) => !r.isAbandoned).toList();
    final completedToday = completedRecords
        .where((r) => _dayOnly(r.createdAt) == today)
        .length;

    final weekRecords = completedRecords
        .where((r) => !_dayOnly(r.createdAt).isBefore(weekCutoff))
        .toList();

    final weeklyStudyTotalMinutes = weekRecords.fold<int>(
      0,
      (sum, r) => sum + (r.actualSeconds / 60).round(),
    );

    final goalRecords =
        weekRecords.where((r) => r.goalOutcome != null).toList();
    final goalsAchieved =
        goalRecords.where((r) => r.goalOutcome == GoalOutcome.met).length;

    final focusPool =
        weekRecords.where((r) => r.focusRating != null).toList();
    final fallbackFocusPool = focusPool.isNotEmpty
        ? focusPool
        : completedRecords.where((r) => r.focusRating != null).toList();
    final avgFocus = fallbackFocusPool.isEmpty
        ? 0.0
        : fallbackFocusPool.fold<int>(
                0,
                (sum, r) => sum + (r.focusRating ?? 0),
              ) /
            fallbackFocusPool.length;

    // Trailing 7-day study bar chart.
    final dayFmt = DateFormat('E', isArabic ? 'ar' : 'en');
    final weeklyDays = List.generate(7, (i) {
      final day = today.subtract(Duration(days: 6 - i));
      final mins = completedRecords
          .where((r) => _dayOnly(r.createdAt) == day)
          .fold<int>(0, (sum, r) => sum + (r.actualSeconds / 60).round());
      return WeeklyStudyDayModel(
        dayLabel: dayFmt.format(day),
        minutes: mins,
        isToday: i == 6,
      );
    });

    // Recent sessions (top 3 from actual history, sorted latest first).
    final dateFmt = DateFormat('d MMM', isArabic ? 'ar' : 'en');
    final recentSessions = sessions.take(3).map((r) {
      final title = (r.goal != null && r.goal!.trim().isNotEmpty)
          ? r.goal!.trim()
          : r.title;
      return StudySessionModel(
        id: r.id,
        title: title,
        dateLabel: dateFmt.format(r.createdAt),
        actualDurationLabel: r.formatDuration(s, r.actualSeconds),
        outcomeLabel: r.statusLabel(s),
        outcomeVariant: r.statusVariant,
        focusScore: r.focusRating ?? 0,
        isMock: false,
      );
    }).toList();

    // Real-pattern insight when unlocked (>= 20 completed sessions).
    String? unlockedInsight;
    if (completedRecords.length >= 20) {
      final awaySessions = completedRecords
          .where((r) => r.phoneLocation == PhoneLocation.away && r.focusRating != null)
          .toList();
      final nearbySessions = completedRecords
          .where((r) => r.phoneLocation == PhoneLocation.nearby && r.focusRating != null)
          .toList();
      if (awaySessions.length >= 3 && nearbySessions.length >= 3) {
        final awayAvg = awaySessions.fold<int>(0, (a, b) => a + b.focusRating!) /
            awaySessions.length;
        final nearbyAvg =
            nearbySessions.fold<int>(0, (a, b) => a + b.focusRating!) /
                nearbySessions.length;
        unlockedInsight = isArabic
            ? 'تركيزك مع الموبايل بعيد (${awayAvg.toStringAsFixed(1)}/5) مقارنة بجنبك (${nearbyAvg.toStringAsFixed(1)}/5).'
            : 'Focus with phone away (${awayAvg.toStringAsFixed(1)}/5) vs nearby (${nearbyAvg.toStringAsFixed(1)}/5).';
      } else {
        unlockedInsight = isArabic
            ? 'متوسط تركيزك عبر ${completedRecords.length} جلسة هو ${avgFocus.toStringAsFixed(1)}/5.'
            : 'Your average focus across ${completedRecords.length} sessions is ${avgFocus.toStringAsFixed(1)}/5.';
      }
    }

    final recs = _buildDynamicRecommendations(
      completedRecords: completedRecords,
      priorityAreas: priorityAreas,
      s: s,
      isArabic: isArabic,
    );

    return HomeDashboardMetrics(
      todayTasks: todayTasks,
      priorityLabels: priorityLabels,
      completedSessionsToday: completedToday,
      nearestDeadlineTitle: nearestDeadlineTitle,
      nearestDeadlineDaysLeft: nearestDeadlineDaysLeft,
      weeklySessionsCount: weekRecords.length,
      weeklyStudyTotalMinutes: weeklyStudyTotalMinutes,
      goalsAchieved: goalsAchieved,
      goalsTotal: goalRecords.length,
      avgFocus: avgFocus,
      completedTotalSessions: completedRecords.length,
      unlockTargetSessions: 20,
      weeklyDays: weeklyDays,
      recentSessions: recentSessions,
      recommendations: recs,
      unlockedInsight: unlockedInsight,
    );
  }

  static List<RecommendationModel> _buildDynamicRecommendations({
    required List<FocusSessionRecord> completedRecords,
    required List<LifeAreaId> priorityAreas,
    required S s,
    required bool isArabic,
  }) {
    final nearbyCount = completedRecords
        .where((r) => r.phoneLocation == PhoneLocation.nearby)
        .length;
    final primaryAreaLabel = priorityAreas.isNotEmpty
        ? priorityAreas.first.title(s)
        : LifeAreaId.learn.title(s);

    final evidenceText = nearbyCount > 0
        ? (isArabic
            ? 'الموبايل كان جنبك في $nearbyCount جلسات'
            : 'Phone was nearby in $nearbyCount sessions')
        : null;

    if (isArabic) {
      return [
        RecommendationModel(
          id: 'r1',
          title: 'قلّل مشتتات الموبايل',
          typeLabel: 'عادة',
          lifeAreaLabel: primaryAreaLabel,
          whyText: 'المسافة عن الموبايل بتفرق أكتر من قوة الإرادة.',
          evidenceText: evidenceText,
          benefitText: 'تركيز أعمق ووقت أطول في المهمة',
          howText: 'حط الموبايل بعيد عن إيدك في جلسة ٢٥ دقيقة.',
          durationMinutes: 25,
          categoryLabel: 'إجراء شخصي',
          icon: Icons.phone_android_rounded,
        ),
        RecommendationModel(
          id: 'r2',
          title: 'ابدأ بقاعدة الـ 10 دقايق',
          typeLabel: 'أسلوب مذاكرة',
          lifeAreaLabel: primaryAreaLabel,
          whyText: 'أصعب خطوة هي أول دقايق في البداية.',
          benefitText: 'دخول أسرع في التركيز من غير ضغط',
          howText: 'اضبط تايمر 10 دقايق لأصغر جزء في المهمة.',
          durationMinutes: 10,
          categoryLabel: 'طريقة مذاكرة',
          icon: Icons.timer_outlined,
        ),
        RecommendationModel(
          id: 'r3',
          title: 'مراجعة نشطة بعد المذاكرة',
          typeLabel: 'أسلوب مذاكرة',
          lifeAreaLabel: LifeAreaId.learn.title(s),
          whyText: 'الاسترجاع من الذاكرة بيثبّت الفهم أسرع من القراءة.',
          benefitText: 'تثبيت أعمق للمعلومة في وقت أقل',
          howText: 'لخّص أهم نقطتين من الذاكرة بعد نهاية الجلسة.',
          durationMinutes: 5,
          categoryLabel: 'محتوى تعليمي',
          icon: Icons.menu_book_rounded,
        ),
      ];
    }

    return [
      RecommendationModel(
        id: 'r1',
        title: 'Reduce Phone Distractions',
        typeLabel: 'Habit',
        lifeAreaLabel: primaryAreaLabel,
        whyText: 'Physical distance beats willpower during deep focus.',
        evidenceText: evidenceText,
        benefitText: 'Longer uninterrupted focus blocks',
        howText: 'Place your phone in another room for a 25-minute block.',
        durationMinutes: 25,
        categoryLabel: 'Personal Action',
        icon: Icons.phone_android_rounded,
      ),
      RecommendationModel(
        id: 'r2',
        title: 'Use the 10-Minute Rule',
        typeLabel: 'Study Method',
        lifeAreaLabel: primaryAreaLabel,
        whyText: 'Resistance usually peaks only before starting.',
        benefitText: 'Frictionless entry into study flow',
        howText: 'Commit to just 10 minutes on the smallest sub-task.',
        durationMinutes: 10,
        categoryLabel: 'Study Technique',
        icon: Icons.timer_outlined,
      ),
      RecommendationModel(
        id: 'r3',
        title: 'Quick Active Recall Wrap-Up',
        typeLabel: 'Study Method',
        lifeAreaLabel: LifeAreaId.learn.title(s),
        whyText: 'Retrieval strengthens retention more than re-reading.',
        benefitText: 'Better memory consolidation in less time',
        howText: 'Write two key takeaways from memory after finishing.',
        durationMinutes: 5,
        categoryLabel: 'Learning',
        icon: Icons.menu_book_rounded,
      ),
    ];
  }
}
