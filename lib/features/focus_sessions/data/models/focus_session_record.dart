import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/generated/l10n.dart';

/// Complete immutable record for a completed or abandoned focus session.
class FocusSessionRecord {
  const FocusSessionRecord({
    required this.id,
    required this.title,
    required this.taskType,
    required this.createdAt,
    required this.plannedSeconds,
    required this.actualSeconds,
    required this.stressLevel,
    required this.energyLevel,
    required this.phoneLocation,
    required this.caffeineStatus,
    required this.hungerStatus,
    required this.isAbandoned,
    this.goal,
    this.todayEstimateScore,
    this.breaksBucket,
    this.distractionsBucket,
    this.goalOutcome,
    this.focusRating,
    this.difficultyRating,
    this.isMock = false,
  });

  final String id;
  final String title;
  final FocusTaskType taskType;
  final DateTime createdAt;
  final int plannedSeconds;
  final int actualSeconds;
  final int stressLevel;
  final int energyLevel;
  final PhoneLocation phoneLocation;
  final CaffeineStatus caffeineStatus;
  final HungerStatus hungerStatus;
  final bool isAbandoned;
  final String? goal;
  final int? todayEstimateScore;
  final BreaksBucket? breaksBucket;
  final DistractionsBucket? distractionsBucket;
  final GoalOutcome? goalOutcome;
  final int? focusRating;
  final int? difficultyRating;
  final bool isMock;

  int get completionPercent {
    if (plannedSeconds <= 0) return 0;
    return ((actualSeconds / plannedSeconds) * 100).round().clamp(0, 100);
  }

  String formatDuration(S s, int seconds) {
    if (seconds < 60) {
      return s.focusSecondsShort(seconds);
    }
    return s.focusMinutesShort((seconds / 60).round());
  }

  NvioChipVariant get statusVariant {
    if (isAbandoned) return NvioChipVariant.neutral;
    if (goalOutcome != null) return goalOutcome!.chipVariant;
    final focus = focusRating ?? 3;
    if (focus >= 4) return NvioChipVariant.ok;
    if (focus == 3) return NvioChipVariant.warning;
    return NvioChipVariant.error;
  }

  String statusLabel(S s) {
    if (isAbandoned) return s.focusAbandonedChip;
    if (goalOutcome != null) return goalOutcome!.label(s);
    final focus = focusRating ?? 3;
    if (focus >= 4) return s.focusOutcomeMet;
    if (focus == 3) return s.focusOutcomePartial;
    return s.focusOutcomeMissed;
  }

  Map<String, dynamic> toFirestoreJson() {
    final startTime = createdAt.subtract(Duration(seconds: actualSeconds));
    return {
      'title': title,
      'goal': goal,
      'task': taskType.name,
      'startTime': startTime.toIso8601String(),
      'plannedMinutes': (plannedSeconds / 60).round(),
      'actualSeconds': actualSeconds,
      'stress': stressLevel,
      'energy': energyLevel,
      'phone': phoneLocation.name,
      'caffeine': caffeineStatus.name,
      'hunger': hungerStatus.name,
      'breaks': breaksBucket?.name,
      'distractions': distractionsBucket?.name,
      'outcome': goalOutcome?.name,
      'focus': focusRating,
      'difficulty': difficultyRating,
      'abandoned': isAbandoned,
      'estimatedScore': todayEstimateScore,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  static FocusSessionRecord fromFirestoreDoc(
    String id,
    Map<String, dynamic> data,
  ) {
    final createdAtRaw = data['createdAt'];
    DateTime createdAt;
    if (createdAtRaw is Timestamp) {
      createdAt = createdAtRaw.toDate();
    } else if (createdAtRaw is String) {
      createdAt = DateTime.tryParse(createdAtRaw) ?? DateTime.now();
    } else {
      createdAt = DateTime.now();
    }

    final plannedMinutes = (data['plannedMinutes'] as num?)?.toInt() ?? 25;
    final actualSeconds = (data['actualSeconds'] as num?)?.toInt() ?? 0;

    return FocusSessionRecord(
      id: id,
      title: data['title']?.toString() ??
          data['goal']?.toString() ??
          data['task']?.toString() ??
          'Focus',
      goal: data['goal']?.toString(),
      taskType: _enumByName(
        FocusTaskType.values,
        data['task']?.toString(),
        FocusTaskType.problems,
      ),
      createdAt: createdAt,
      plannedSeconds: (plannedMinutes * 60).clamp(60, 240 * 60),
      actualSeconds: actualSeconds,
      stressLevel: ((data['stress'] as num?)?.toInt() ?? 2).clamp(1, 5),
      energyLevel: ((data['energy'] as num?)?.toInt() ?? 3).clamp(1, 5),
      phoneLocation: _enumByName(
        PhoneLocation.values,
        data['phone']?.toString(),
        PhoneLocation.away,
      ),
      caffeineStatus: _enumByName(
        CaffeineStatus.values,
        data['caffeine']?.toString(),
        CaffeineStatus.none,
      ),
      hungerStatus: _enumByName(
        HungerStatus.values,
        data['hunger']?.toString(),
        HungerStatus.full,
      ),
      todayEstimateScore: (data['estimatedScore'] as num?)?.toInt(),
      breaksBucket: _nullableEnumByName(
        BreaksBucket.values,
        data['breaks']?.toString(),
      ),
      distractionsBucket: _nullableEnumByName(
        DistractionsBucket.values,
        data['distractions']?.toString(),
      ),
      goalOutcome: _nullableEnumByName(
        GoalOutcome.values,
        data['outcome']?.toString(),
      ),
      focusRating: (data['focus'] as num?)?.toInt(),
      difficultyRating: (data['difficulty'] as num?)?.toInt(),
      isAbandoned: data['abandoned'] == true,
      isMock: false,
    );
  }

  static T _enumByName<T extends Enum>(
    List<T> values,
    String? name,
    T fallback,
  ) {
    if (name == null) return fallback;
    for (final v in values) {
      if (v.name == name) return v;
    }
    return fallback;
  }

  static T? _nullableEnumByName<T extends Enum>(
    List<T> values,
    String? name,
  ) {
    if (name == null) return null;
    for (final v in values) {
      if (v.name == name) return v;
    }
    return null;
  }
}
