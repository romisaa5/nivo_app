import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/planner/data/models/planner_deadline_model.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';

/// Immutable UI state for the Planner ("المخطط") feature.
class PlannerState {
  const PlannerState({
    this.availableHours = 2,
    this.activeTab = PlannerSubTab.myPlan,
    required this.tasks,
    required this.deadlines,
    this.isLightenDismissed = false,
  });

  final int availableHours;
  final PlannerSubTab activeTab;
  final List<PlannerItemModel> tasks;
  final List<PlannerDeadlineModel> deadlines;
  final bool isLightenDismissed;

  int get capacityMinutes => availableHours * 60;

  List<PlannerItemModel> get todayTasks {
    final now = DateTime.now();
    return tasks.where((t) => !t.isFutureComparedTo(now)).toList();
  }

  /// Active remaining minutes scheduled for Today (updates as tasks are added,
  /// completed, or removed).
  int get todayActiveMinutes => todayTasks
      .where((t) => !t.isDone)
      .fold<int>(0, (sum, item) => sum + item.durationMinutes);

  bool get isOverCapacity => todayActiveMinutes > capacityMinutes;

  /// Future-dated tasks sorted chronologically by scheduled date and start time.
  List<PlannerItemModel> get upcomingTasks {
    final now = DateTime.now();
    final future = tasks.where((t) => t.isFutureComparedTo(now)).toList();
    future.sort((a, b) {
      final dateCmp = PlannerItemModel.dateOnly(a.scheduledDate)
          .compareTo(PlannerItemModel.dateOnly(b.scheduledDate));
      if (dateCmp != 0) return dateCmp;
      final aMins =
          a.startTime == null ? 9999 : (a.startTime!.hour * 60) + a.startTime!.minute;
      final bMins =
          b.startTime == null ? 9999 : (b.startTime!.hour * 60) + b.startTime!.minute;
      return aMins.compareTo(bMins);
    });
    return future;
  }

  /// Chronologically sorted deadlines.
  List<PlannerDeadlineModel> get sortedDeadlines {
    final list = List<PlannerDeadlineModel>.from(deadlines);
    list.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return list;
  }

  /// Returns active areas whose micro-step isn't already sitting undone today,
  /// ordered with starred priorities first.
  List<LifeAreaId> unaddedSuggestionAreas(
    Set<LifeAreaId> activeAreas,
    List<LifeAreaId> priorityAreas,
  ) {
    final presentToday = todayTasks
        .where((t) => !t.isDone)
        .map((t) => t.suggestionAreaId ?? t.areaId)
        .whereType<LifeAreaId>()
        .toSet();

    final available = activeAreas
        .where((id) => !presentToday.contains(id))
        .toList();
    available.sort((a, b) {
      final aPrio = priorityAreas.contains(a) ? 0 : 1;
      final bPrio = priorityAreas.contains(b) ? 0 : 1;
      return aPrio.compareTo(bPrio);
    });
    return available;
  }

  PlannerState copyWith({
    int? availableHours,
    PlannerSubTab? activeTab,
    List<PlannerItemModel>? tasks,
    List<PlannerDeadlineModel>? deadlines,
    bool? isLightenDismissed,
  }) {
    return PlannerState(
      availableHours: availableHours ?? this.availableHours,
      activeTab: activeTab ?? this.activeTab,
      tasks: tasks ?? this.tasks,
      deadlines: deadlines ?? this.deadlines,
      isLightenDismissed: isLightenDismissed ?? this.isLightenDismissed,
    );
  }
}
