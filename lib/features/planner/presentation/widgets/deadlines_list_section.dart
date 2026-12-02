import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/planner/data/models/planner_deadline_model.dart';
import 'package:nivo/features/planner/presentation/widgets/deadline_tile.dart';
import 'package:nivo/generated/l10n.dart';

/// Chronologically ordered list of deadlines or calm empty state with an
/// invitation to add an exam or submission.
class DeadlinesListSection extends StatelessWidget {
  const DeadlinesListSection({
    super.key,
    required this.deadlines,
    required this.onDeleteDeadline,
    required this.onOpenAddDeadline,
  });

  final List<PlannerDeadlineModel> deadlines;
  final ValueChanged<String> onDeleteDeadline;
  final VoidCallback onOpenAddDeadline;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    if (deadlines.isEmpty) {
      return NvioCard(
        style: NvioCardStyle.dashed,
        child: Column(
          children: [
            Icon(
              Icons.event_available_outlined,
              size: 28.sp,
              color: palette.accentLight,
            ),
            10.h.ph,
            Text(
              s.plannerDeadlinesEmpty,
              textAlign: TextAlign.center,
              style: AppTextStyles.font14Regular.copyWith(
                color: palette.bodyColor,
                height: 1.5,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            14.h.ph,
            BouncyTap(
              onTap: onOpenAddDeadline,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 9.h),
                decoration: BoxDecoration(
                  color: palette.accentSoftFill,
                  borderRadius: BorderRadius.circular(100.r),
                  border: Border.all(color: palette.accentBorder, width: 1.w),
                ),
                child: Text(
                  s.plannerDeadlinesAddButton,
                  style: AppTextStyles.font12Bold.copyWith(
                    color: palette.accentLight,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int i = 0; i < deadlines.length; i++) ...[
          StaggeredSpringEntrance(
            index: i,
            child: DeadlineTile(
              key: ValueKey<String>(deadlines[i].id),
              deadline: deadlines[i],
              onDelete: () => onDeleteDeadline(deadlines[i].id),
            ),
          ),
          if (i < deadlines.length - 1) 10.h.ph,
        ],
      ],
    );
  }
}
