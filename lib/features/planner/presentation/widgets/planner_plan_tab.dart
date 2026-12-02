import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/planner/data/models/planner_completed_session.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_cubit.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_state.dart';
import 'package:nivo/features/planner/presentation/widgets/study_sessions_shortcut_card.dart';
import 'package:nivo/features/planner/presentation/widgets/today_plan_section.dart';
import 'package:nivo/features/planner/presentation/widgets/upcoming_plan_section.dart';

/// Tab 1 ("خطتي") body composing Today's Plan, conditional Upcoming tasks,
/// and the compact Study Sessions shortcut card.
class PlannerPlanTab extends StatelessWidget {
  const PlannerPlanTab({
    super.key,
    required this.state,
    required this.cubit,
    required this.completedSessionsToday,
    required this.onOpenAddSheet,
    required this.onStartSession,
    required this.onOpenHistory,
    required this.onOpenAnalytics,
  });

  final PlannerState state;
  final PlannerCubit cubit;
  final List<PlannerCompletedSession> completedSessionsToday;
  final VoidCallback onOpenAddSheet;
  final VoidCallback onStartSession;
  final VoidCallback onOpenHistory;
  final VoidCallback onOpenAnalytics;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TodayPlanSection(
          tasks: state.todayTasks,
          completedSessions: completedSessionsToday,
          onToggleDone: cubit.toggleTaskDone,
          onDeleteTask: cubit.deleteTask,
          onOpenAddSheet: onOpenAddSheet,
        ),
        UpcomingPlanSection(
          tasks: state.upcomingTasks,
          onToggleDone: cubit.toggleTaskDone,
          onDeleteTask: cubit.deleteTask,
        ),
        18.h.ph,
        StaggeredSpringEntrance(
          index: 2,
          child: StudySessionsShortcutCard(
            onStartSession: onStartSession,
            onHistoryTap: onOpenHistory,
            onAnalyticsTap: onOpenAnalytics,
          ),
        ),
      ],
    );
  }
}
