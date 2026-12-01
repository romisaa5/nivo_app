import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/generated/l10n.dart';

/// Complete immutable record for a completed, abandoned, or mock focus
/// session.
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
}
