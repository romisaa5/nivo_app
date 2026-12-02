import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Calm empty state for Today's Plan confirming an empty schedule is okay.
class PlannerEmptyState extends StatelessWidget {
  const PlannerEmptyState({
    super.key,
    required this.onAddTap,
  });

  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return NvioCard(
      style: NvioCardStyle.dashed,
      child: Column(
        children: [
          Icon(
            Icons.spa_outlined,
            size: 28.sp,
            color: palette.accentLight,
          ),
          10.h.ph,
          Text(
            s.plannerEmptyTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.font14SemiBold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          BouncyTap(
            onTap: onAddTap,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 9.h),
              decoration: BoxDecoration(
                color: palette.accentSoftFill,
                borderRadius: BorderRadius.circular(100.r),
                border: Border.all(color: palette.accentBorder, width: 1.w),
              ),
              child: Text(
                s.plannerEmptyAddButton,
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
}
