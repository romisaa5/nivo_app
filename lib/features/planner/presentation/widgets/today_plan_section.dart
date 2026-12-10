import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/planner/data/models/planner_completed_session.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';
import 'package:nivo/features/planner/presentation/widgets/completed_session_tile.dart';
import 'package:nivo/features/planner/presentation/widgets/plan_task_tile.dart';
import 'package:nivo/features/planner/presentation/widgets/planner_empty_state.dart';
import 'package:nivo/generated/l10n.dart';

/// Today's Plan section listing read-only finished focus sessions followed by
/// interactive planned task items (or calm empty state).
class TodayPlanSection extends StatelessWidget {
  const TodayPlanSection({
    super.key,
    required this.tasks,
    required this.completedSessions,
    required this.onToggleDone,
    required this.onDeleteTask,
    required this.onOpenAddSheet,
  });

  final List<PlannerItemModel> tasks;
  final List<PlannerCompletedSession> completedSessions;
  final ValueChanged<String> onToggleDone;
  final ValueChanged<String> onDeleteTask;
  final VoidCallback onOpenAddSheet;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          s.plannerTodayTitle,
          style: AppTextStyles.font16Bold.copyWith(
            color: palette.titleColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        10.h.ph,
        if (completedSessions.isNotEmpty) ...[
          for (int i = 0; i < completedSessions.length; i++) ...[
            StaggeredSpringEntrance(
              index: i,
              child: CompletedSessionTile(
                key: ValueKey<String>('cs_${completedSessions[i].id}'),
                session: completedSessions[i],
              ),
            ),
            10.h.ph,
          ],
        ],
        AnimatedSize(
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          alignment: AlignmentDirectional.topCenter,
          child: tasks.isEmpty
              ? PlannerEmptyState(onAddTap: onOpenAddSheet)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (int i = 0; i < tasks.length; i++) ...[
                      StaggeredSpringEntrance(
                        index: i,
                        child: PlanTaskTile(
                          key: ValueKey<String>(tasks[i].id),
                          item: tasks[i],
                          onToggleDone: () => onToggleDone(tasks[i].id),
                          onDelete: () => onDeleteTask(tasks[i].id),
                        ),
                      ),
                      if (i < tasks.length - 1) 10.h.ph,
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}
