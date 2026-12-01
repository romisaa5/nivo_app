import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';

/// Sample mock history records for the Focus Sessions feature preview.
class MockFocusSessionsData {
  const MockFocusSessionsData._();

  static List<FocusSessionRecord> initialHistory(bool isArabic) {
    final now = DateTime.now();
    return [
      FocusSessionRecord(
        id: 'mock_1',
        title: isArabic ? 'مراجعة شبكات الحاسب' : 'Computer Networks Review',
        goal: isArabic
            ? 'تلخيص الفصل الثالث بالكامل'
            : 'Summarize Chapter 3 completely',
        taskType: FocusTaskType.review,
        createdAt: now.subtract(const Duration(hours: 3)),
        plannedSeconds: 45 * 60,
        actualSeconds: 45 * 60,
        stressLevel: 2,
        energyLevel: 4,
        phoneLocation: PhoneLocation.away,
        caffeineStatus: CaffeineStatus.hadSome,
        hungerStatus: HungerStatus.full,
        todayEstimateScore: 82,
        breaksBucket: BreaksBucket.one,
        distractionsBucket: DistractionsBucket.zero,
        goalOutcome: GoalOutcome.met,
        focusRating: 5,
        difficultyRating: 3,
        isAbandoned: false,
        isMock: true,
      ),
      FocusSessionRecord(
        id: 'mock_2',
        title: isArabic ? 'حل مسائل خوارزميات' : 'Algorithm Problem Set',
        goal: isArabic ? 'حل 10 مسائل Graph' : 'Solve 10 Graph problems',
        taskType: FocusTaskType.problems,
        createdAt: now.subtract(const Duration(days: 1, hours: 2)),
        plannedSeconds: 60 * 60,
        actualSeconds: 42 * 60,
        stressLevel: 3,
        energyLevel: 3,
        phoneLocation: PhoneLocation.nearby,
        caffeineStatus: CaffeineStatus.none,
        hungerStatus: HungerStatus.full,
        todayEstimateScore: 68,
        breaksBucket: BreaksBucket.two,
        distractionsBucket: DistractionsBucket.threeToFive,
        goalOutcome: GoalOutcome.partial,
        focusRating: 3,
        difficultyRating: 4,
        isAbandoned: false,
        isMock: true,
      ),
      FocusSessionRecord(
        id: 'mock_3',
        title: isArabic ? 'قراءة فصل قواعد البيانات' : 'Database Systems Reading',
        taskType: FocusTaskType.reading,
        createdAt: now.subtract(const Duration(days: 2, hours: 5)),
        plannedSeconds: 25 * 60,
        actualSeconds: 20 * 60,
        stressLevel: 4,
        energyLevel: 2,
        phoneLocation: PhoneLocation.nearby,
        caffeineStatus: CaffeineStatus.none,
        hungerStatus: HungerStatus.hungry,
        todayEstimateScore: 54,
        breaksBucket: BreaksBucket.one,
        distractionsBucket: DistractionsBucket.sixPlus,
        focusRating: 2,
        difficultyRating: 4,
        isAbandoned: false,
        isMock: true,
      ),
    ];
  }
}
