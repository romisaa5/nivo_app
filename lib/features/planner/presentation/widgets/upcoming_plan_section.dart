import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';
import 'package:nivo/features/planner/presentation/widgets/plan_task_tile.dart';
import 'package:nivo/generated/l10n.dart';

/// Chronologically ordered list of future-dated tasks ("الأيام الجاية"),
/// rendered only when upcoming items exist.
class UpcomingPlanSection extends StatelessWidget {
  const UpcomingPlanSection({
    super.key,
    required this.tasks,
    required this.onToggleDone,
    required this.onDeleteTask,
  });

  final List<PlannerItemModel> tasks;
  final ValueChanged<String> onToggleDone;
  final ValueChanged<String> onDeleteTask;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) return const SizedBox.shrink();

    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Padding(
      padding: EdgeInsetsDirectional.only(top: 18.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.plannerUpcomingTitle,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          10.h.ph,
          for (int i = 0; i < tasks.length; i++) ...[
            StaggeredSpringEntrance(
              index: i,
              child: PlanTaskTile(
                key: ValueKey<String>(tasks[i].id),
                item: tasks[i],
                showDate: true,
                onToggleDone: () => onToggleDone(tasks[i].id),
                onDelete: () => onDeleteTask(tasks[i].id),
              ),
            ),
            if (i < tasks.length - 1) 10.h.ph,
          ],
        ],
      ),
    );
  }
}
