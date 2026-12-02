import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/planner/data/models/planner_deadline_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Card tile displaying an important deadline's title, formatted date,
/// color-coded countdown chip, and subtle delete button.
class DeadlineTile extends StatelessWidget {
  const DeadlineTile({
    super.key,
    required this.deadline,
    required this.onDelete,
  });

  final PlannerDeadlineModel deadline;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final locale = Localizations.localeOf(context).languageCode;
    final now = DateTime.now();
    final dateText = DateFormat('EEE, d MMM', locale).format(deadline.dueDate);

    return NvioCard(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
      child: Row(
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(
              color: palette.accentSoftFill,
              borderRadius: BorderRadius.circular(11.r),
            ),
            child: Icon(
              Icons.event_rounded,
              size: 18.sp,
              color: palette.accentLight,
            ),
          ),
          12.w.pw,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  deadline.title,
                  style: AppTextStyles.font14Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                4.h.ph,
                Text(
                  dateText,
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
            label: deadline.badgeLabel(s, now),
            variant: deadline.badgeVariant(now),
          ),
          6.w.pw,
          Tooltip(
            message: s.plannerTaskRemoveTooltip,
            child: BouncyTap(
              onTap: () {
                HapticFeedback.lightImpact();
                onDelete();
              },
              child: Padding(
                padding: EdgeInsets.all(4.w),
                child: Icon(
                  Icons.delete_outline_rounded,
                  size: 18.sp,
                  color: palette.mutedColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
