import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/planner/data/models/planner_completed_session.dart';
import 'package:nivo/generated/l10n.dart';

/// Read-only tile displaying a focus session finished today inside [TodayPlanSection].
class CompletedSessionTile extends StatelessWidget {
  const CompletedSessionTile({
    super.key,
    required this.session,
  });

  final PlannerCompletedSession session;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: palette.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: palette.successColor.withValues(alpha: 0.35),
          width: 1.w,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 34.w,
            height: 34.w,
            decoration: BoxDecoration(
              color: palette.successSoftFill,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_rounded,
              size: 18.sp,
              color: palette.successColor,
            ),
          ),
          10.w.pw,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.plannerCompletedSessionTitle(session.label),
                  style: AppTextStyles.font13Regular.copyWith(
                    fontWeight: FontWeight.w600,
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                3.h.ph,
                Text(
                  s.plannerCompletedSessionMeta(session.durationMinutes),
                  style: AppTextStyles.font12Regular.copyWith(
                    color: palette.mutedColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ],
            ),
          ),
          8.w.pw,
          NvioChip(
            label: s.plannerCompletedChip,
            variant: NvioChipVariant.ok,
          ),
        ],
      ),
    );
  }
}
