import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/generated/l10n.dart';

enum FocusTaskType { problems, review, summary, reading }

enum PhoneLocation { nearby, away }

enum CaffeineStatus { hadSome, none }

enum HungerStatus { hungry, full }

enum BreaksBucket { zero, one, two, threePlus }

enum DistractionsBucket { zero, oneToTwo, threeToFive, sixPlus }

enum GoalOutcome { met, partial, missed }

extension FocusTaskTypeLabel on FocusTaskType {
  String label(S s) => switch (this) {
        FocusTaskType.problems => s.focusTaskProblems,
        FocusTaskType.review => s.focusTaskReview,
        FocusTaskType.summary => s.focusTaskSummary,
        FocusTaskType.reading => s.focusTaskReading,
      };
}

extension PhoneLocationLabel on PhoneLocation {
  String label(S s) => switch (this) {
        PhoneLocation.nearby => s.focusPhoneNearby,
        PhoneLocation.away => s.focusPhoneAway,
      };
}

extension CaffeineStatusLabel on CaffeineStatus {
  String label(S s) => switch (this) {
        CaffeineStatus.hadSome => s.focusCaffeineYes,
        CaffeineStatus.none => s.focusCaffeineNo,
      };
}

extension HungerStatusLabel on HungerStatus {
  String label(S s) => switch (this) {
        HungerStatus.hungry => s.focusHungerHungry,
        HungerStatus.full => s.focusHungerFull,
      };
}

extension BreaksBucketLabel on BreaksBucket {
  String label(S s) => switch (this) {
        BreaksBucket.zero => s.focusBreaks0,
        BreaksBucket.one => s.focusBreaks1,
        BreaksBucket.two => s.focusBreaks2,
        BreaksBucket.threePlus => s.focusBreaks3Plus,
      };
}

extension DistractionsBucketLabel on DistractionsBucket {
  String label(S s) => switch (this) {
        DistractionsBucket.zero => s.focusDistractions0,
        DistractionsBucket.oneToTwo => s.focusDistractions1To2,
        DistractionsBucket.threeToFive => s.focusDistractions3To5,
        DistractionsBucket.sixPlus => s.focusDistractions6Plus,
      };
}

extension GoalOutcomeX on GoalOutcome {
  String label(S s) => switch (this) {
        GoalOutcome.met => s.focusOutcomeMet,
        GoalOutcome.partial => s.focusOutcomePartial,
        GoalOutcome.missed => s.focusOutcomeMissed,
      };

  NvioChipVariant get chipVariant => switch (this) {
        GoalOutcome.met => NvioChipVariant.ok,
        GoalOutcome.partial => NvioChipVariant.warning,
        GoalOutcome.missed => NvioChipVariant.error,
      };
}
