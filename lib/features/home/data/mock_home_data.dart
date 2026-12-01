import 'package:flutter/material.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/home/data/models/planner_task_model.dart';
import 'package:nivo/features/home/data/models/recommendation_model.dart';
import 'package:nivo/features/home/data/models/study_session_model.dart';
import 'package:nivo/features/home/data/models/weekly_study_day_model.dart';

/// Locale-aware mock datasets for the Home dashboard UI preview.
class MockHomeData {
  const MockHomeData._();

  static List<PlannerTaskModel> todayTasks(bool isArabic) {
    if (isArabic) {
      return const [
        PlannerTaskModel(
          id: 't1',
          title: 'مراجعة ملخص شبكات الحاسب',
          durationLabel: '45 د',
          isHighPriority: true,
        ),
        PlannerTaskModel(
          id: 't2',
          title: 'حل 10 مسائل خوارزميات',
          durationLabel: '30 د',
          isHighPriority: true,
        ),
        PlannerTaskModel(
          id: 't3',
          title: 'قراءة فصل هندسة البرمجيات',
          durationLabel: '25 د',
        ),
        PlannerTaskModel(
          id: 't4',
          title: 'ترتيب ملاحظات المحاضرة',
          durationLabel: '15 د',
        ),
      ];
    }
    return const [
      PlannerTaskModel(
        id: 't1',
        title: 'Review Computer Networks summary',
        durationLabel: '45m',
        isHighPriority: true,
      ),
      PlannerTaskModel(
        id: 't2',
        title: 'Solve 10 algorithm problems',
        durationLabel: '30m',
        isHighPriority: true,
      ),
      PlannerTaskModel(
        id: 't3',
        title: 'Read Software Engineering chapter',
        durationLabel: '25m',
      ),
      PlannerTaskModel(
        id: 't4',
        title: 'Organize lecture notes',
        durationLabel: '15m',
      ),
    ];
  }

  static List<RecommendationModel> recommendations(bool isArabic) {
    if (isArabic) {
      return const [
        RecommendationModel(
          id: 'r1',
          title: 'قلّل مشتتات الموبايل',
          typeLabel: 'عادة',
          lifeAreaLabel: 'التعلّم والمعرفة',
          whyText: 'المسافة عن الموبايل بتفرق أكثر من الإرادة.',
          evidenceText: 'الموبايل كان جنبك في 19 جلسات',
          benefitText: 'تركيز أطول',
          howText: 'حط الموبايل بره الأوضة في جلسة 30 دقيقة.',
          durationMinutes: 30,
          categoryLabel: 'إجراء شخصي',
          icon: Icons.phone_android_rounded,
        ),
        RecommendationModel(
          id: 'r2',
          title: 'ابدأ بقاعدة الـ 10 دقايق',
          typeLabel: 'أسلوب مذاكرة',
          lifeAreaLabel: 'التعلّم والمعرفة',
          whyText: 'المقاومة دايمًا في البداية بس.',
          benefitText: 'دخول أسرع في المود من غير ضغط',
          howText: 'اضبط تايمر 10 دقايق لأصغر جزء في المهمة.',
          durationMinutes: 10,
          categoryLabel: 'طريقة مذاكرة',
          icon: Icons.timer_outlined,
        ),
        RecommendationModel(
          id: 'r3',
          title: 'شرح بصري للاستذكار النشط',
          typeLabel: 'فيديو',
          lifeAreaLabel: 'الصحة النفسية',
          whyText: 'الاسترجاع بيضاعف التثبيت مقارنة بإعادة القراءة.',
          benefitText: 'تثبيت أعمق للمعلومة في وقت أقل',
          howText: 'لخّص صفحتين من الذاكرة بعد الجلسة.',
          durationMinutes: 15,
          categoryLabel: 'محتوى تعليمي',
          icon: Icons.menu_book_rounded,
        ),
      ];
    }
    return const [
      RecommendationModel(
        id: 'r1',
        title: 'Reduce phone distractions',
        typeLabel: 'Habit',
        lifeAreaLabel: 'Learning & Knowledge',
        whyText: 'Physical distance from your phone beats willpower.',
        evidenceText: 'Phone was nearby in 19 sessions',
        benefitText: 'Longer uninterrupted focus',
        howText: 'Place your phone in another room for a 30m session.',
        durationMinutes: 30,
        categoryLabel: 'Personal Action',
        icon: Icons.phone_android_rounded,
      ),
      RecommendationModel(
        id: 'r2',
        title: 'Start with the 10-minute rule',
        typeLabel: 'Study Method',
        lifeAreaLabel: 'Learning & Knowledge',
        whyText: 'Friction is highest only before you begin.',
        benefitText: 'Low-pressure momentum into deep work',
        howText: 'Run a 10m timer on the smallest piece of the task.',
        durationMinutes: 10,
        categoryLabel: 'Study Method',
        icon: Icons.timer_outlined,
      ),
      RecommendationModel(
        id: 'r3',
        title: 'Visual guide to active recall',
        typeLabel: 'Video',
        lifeAreaLabel: 'Mental Health',
        whyText: 'Retrieval beats passive re-reading for retention.',
        benefitText: 'Deeper memory in less study time',
        howText: 'Write a 2-minute summary from memory after finishing.',
        durationMinutes: 15,
        categoryLabel: 'Educational',
        icon: Icons.menu_book_rounded,
      ),
    ];
  }

  static List<WeeklyStudyDayModel> weeklyStudyDays(bool isArabic) {
    if (isArabic) {
      return const [
        WeeklyStudyDayModel(dayLabel: 'خميس', minutes: 45),
        WeeklyStudyDayModel(dayLabel: 'جمعة', minutes: 30),
        WeeklyStudyDayModel(dayLabel: 'سبت', minutes: 75),
        WeeklyStudyDayModel(dayLabel: 'أحد', minutes: 60),
        WeeklyStudyDayModel(dayLabel: 'إثنين', minutes: 95),
        WeeklyStudyDayModel(dayLabel: 'ثلاثاء', minutes: 50),
        WeeklyStudyDayModel(dayLabel: 'أربعاء', minutes: 80, isToday: true),
      ];
    }
    return const [
      WeeklyStudyDayModel(dayLabel: 'Thu', minutes: 45),
      WeeklyStudyDayModel(dayLabel: 'Fri', minutes: 30),
      WeeklyStudyDayModel(dayLabel: 'Sat', minutes: 75),
      WeeklyStudyDayModel(dayLabel: 'Sun', minutes: 60),
      WeeklyStudyDayModel(dayLabel: 'Mon', minutes: 95),
      WeeklyStudyDayModel(dayLabel: 'Tue', minutes: 50),
      WeeklyStudyDayModel(dayLabel: 'Wed', minutes: 80, isToday: true),
    ];
  }

  static List<StudySessionModel> recentSessions(bool isArabic) {
    if (isArabic) {
      return const [
        StudySessionModel(
          id: 's1',
          title: 'مراجعة شبكات الحاسب',
          dateLabel: 'اليوم • 4:30 م',
          actualDurationLabel: '45 دقيقة',
          outcomeLabel: 'أنجزت الهدف',
          outcomeVariant: NvioChipVariant.ok,
          focusScore: 5,
        ),
        StudySessionModel(
          id: 's2',
          title: 'حل مسائل خوارزميات',
          dateLabel: 'أمس • 8:15 م',
          actualDurationLabel: '35 دقيقة',
          outcomeLabel: 'نص الهدف',
          outcomeVariant: NvioChipVariant.warning,
          focusScore: 3,
        ),
        StudySessionModel(
          id: 's3',
          title: 'قراءة فصل قواعد البيانات',
          dateLabel: 'من يومين • 6:00 م',
          actualDurationLabel: '20 دقيقة',
          outcomeLabel: 'مشتت شوية',
          outcomeVariant: NvioChipVariant.error,
          focusScore: 2,
        ),
      ];
    }
    return const [
      StudySessionModel(
        id: 's1',
        title: 'Computer Networks Review',
        dateLabel: 'Today • 4:30 PM',
        actualDurationLabel: '45 min',
        outcomeLabel: 'Goal met',
        outcomeVariant: NvioChipVariant.ok,
        focusScore: 5,
      ),
      StudySessionModel(
        id: 's2',
        title: 'Algorithm Practice',
        dateLabel: 'Yesterday • 8:15 PM',
        actualDurationLabel: '35 min',
        outcomeLabel: 'Partial',
        outcomeVariant: NvioChipVariant.warning,
        focusScore: 3,
      ),
      StudySessionModel(
        id: 's3',
        title: 'Database Systems Chapter',
        dateLabel: '2 days ago • 6:00 PM',
        actualDurationLabel: '20 min',
        outcomeLabel: 'Distracted',
        outcomeVariant: NvioChipVariant.error,
        focusScore: 2,
      ),
    ];
  }
}
