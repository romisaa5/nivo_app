import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/home/data/models/planner_task_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Card summarizing today's priorities, top 3 tasks, completed sessions,
/// nearest deadline, and CTAs for Focus or Nevo chat.
class TodayOverviewCard extends StatelessWidget {
  const TodayOverviewCard({
    super.key,
    required this.tasks,
    required this.completedSessionsToday,
    required this.nearestDeadlineTitle,
    required this.nearestDeadlineDaysLeft,
    required this.onOpenPlanner,
    required this.onStartFocus,
    required this.onTalkToNevo,
    this.priorityLabels,
  });

  final List<PlannerTaskModel> tasks;
  final int completedSessionsToday;
  final String nearestDeadlineTitle;
  final int nearestDeadlineDaysLeft;
  final VoidCallback onOpenPlanner;
  final VoidCallback onStartFocus;
  final VoidCallback onTalkToNevo;
  final List<String>? priorityLabels;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final visibleTasks = tasks.take(3).toList();
    final extraCount = tasks.length - visibleTasks.length;

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.homeTodayOverviewTitle,
                  textAlign: TextAlign.start,
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              8.w.pw,
              BouncyTap(
                onTap: onOpenPlanner,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
                  decoration: BoxDecoration(
                    color: palette.elevatedSurface,
                    borderRadius: BorderRadius.circular(100.r),
                    border:
                        Border.all(color: palette.elevatedBorder, width: 1.w),
                  ),
                  child: Text(
                    s.homePlannerButton,
                    style: AppTextStyles.font13Regular.copyWith(
                      fontWeight: FontWeight.w600,
                      color: palette.bodyColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
          12.h.ph,
          if (priorityLabels == null || priorityLabels!.isNotEmpty) ...[
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: priorityLabels != null
                  ? [
                      for (final label in priorityLabels!)
                        NvioChip(
                          label: label,
                          variant: NvioChipVariant.ok,
                        ),
                    ]
                  : [
                      NvioChip(
                        label: s.homePriorityLearning,
                        variant: NvioChipVariant.ok,
                      ),
                      NvioChip(
                        label: s.homePriorityMentalHealth,
                        variant: NvioChipVariant.ok,
                      ),
                    ],
            ),
            14.h.ph,
          ],
          if (visibleTasks.isEmpty)
            Text(
              s.homeNoTasksCalm,
              textAlign: TextAlign.start,
              style: AppTextStyles.font14Regular.copyWith(
                color: palette.mutedColor,
                height: 1.5,
                letterSpacing: isRtl ? 0 : null,
              ),
            )
          else ...[
            for (int i = 0; i < visibleTasks.length; i++) ...[
              StaggeredSpringEntrance(
                index: i,
                child: _TaskPreviewRow(task: visibleTasks[i]),
              ),
              if (i < visibleTasks.length - 1) 8.h.ph,
            ],
            if (extraCount > 0) ...[
              8.h.ph,
              Text(
                s.homeMoreTasksNote(extraCount),
                textAlign: TextAlign.start,
                style: AppTextStyles.font12Regular.copyWith(
                  color: palette.mutedColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ],
          ],
          12.h.ph,
          Row(
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                size: 15.sp,
                color: palette.successColor,
              ),
              6.w.pw,
              Expanded(
                child: Text(
                  s.homeCompletedSessionsToday(completedSessionsToday),
                  style: AppTextStyles.font12Regular.copyWith(
                    color: palette.bodyColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
            ],
          ),
          if (nearestDeadlineTitle.trim().isNotEmpty) ...[
            6.h.ph,
            Row(
              children: [
                Icon(
                  Icons.event_outlined,
                  size: 15.sp,
                  color: palette.warningColor,
                ),
                6.w.pw,
                Expanded(
                  child: Text(
                    s.homeNearestDeadline(
                      nearestDeadlineTitle,
                      nearestDeadlineDaysLeft,
                    ),
                    style: AppTextStyles.font12Regular.copyWith(
                      color: palette.mutedColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ],
            ),
          ],
          16.h.ph,
          Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: [
              BouncyTap(
                onTap: onStartFocus,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 18.w, vertical: 11.h),
                  decoration: BoxDecoration(
                    color: palette.accentPrimary,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Text(
                    s.homeStartFocusButton,
                    style: AppTextStyles.font14Bold.copyWith(
                      color: palette.onAccent,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ),
              BouncyTap(
                onTap: onTalkToNevo,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 18.w, vertical: 11.h),
                  decoration: BoxDecoration(
                    color: palette.elevatedSurface,
                    borderRadius: BorderRadius.circular(100.r),
                    border:
                        Border.all(color: palette.elevatedBorder, width: 1.w),
                  ),
                  child: Text(
                    s.homeTalkToNevoButton,
                    style: AppTextStyles.font14SemiBold.copyWith(
                      color: palette.bodyColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TaskPreviewRow extends StatelessWidget {
  const _TaskPreviewRow({required this.task});

  final PlannerTaskModel task;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Row(
      children: [
        Container(
          width: 6.w,
          height: 6.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: task.isHighPriority
                ? palette.accentLight
                : palette.mutedColor,
          ),
        ),
        8.w.pw,
        Expanded(
          child: Text(
            task.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.font14Medium.copyWith(
              color: palette.bodyColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
        6.w.pw,
        Text(
          task.durationLabel,
          style: AppTextStyles.font12Regular.copyWith(
            color: palette.mutedColor,
          ),
        ),
        if (task.isHighPriority) ...[
          4.w.pw,
          Icon(
            Icons.star_rounded,
            size: 15.sp,
            color: palette.warningColor,
          ),
        ],
      ],
    );
  }
}
