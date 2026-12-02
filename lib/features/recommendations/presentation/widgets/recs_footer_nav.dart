import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/generated/l10n.dart';

/// Footer section showing the conditional Interacted Items pill alongside clean
/// navigation pills to Analytics ("تحليلاتي") and Growth ("رحلتي").
class RecsFooterNav extends StatelessWidget {
  const RecsFooterNav({
    super.key,
    required this.interactionCount,
    required this.onOpenInteractions,
    required this.onOpenAnalytics,
    required this.onOpenGrowth,
  });

  final int interactionCount;
  final VoidCallback onOpenInteractions;
  final VoidCallback onOpenAnalytics;
  final VoidCallback onOpenGrowth;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (interactionCount > 0) ...[
          BouncyTap(
            onTap: onOpenInteractions,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
              decoration: BoxDecoration(
                color: palette.accentSoftFill,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: palette.accentBorder, width: 1.w),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history_rounded,
                    size: 16.sp,
                    color: palette.accentLight,
                  ),
                  6.w.pw,
                  Text(
                    s.recsInteractedPill(interactionCount),
                    style: AppTextStyles.font12Bold.copyWith(
                      color: palette.accentLight,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
          12.h.ph,
        ],
        Row(
          children: [
            Expanded(
              child: _NavButton(
                label: s.recsFooterAnalytics,
                icon: Icons.insights_rounded,
                onTap: onOpenAnalytics,
              ),
            ),
            10.w.pw,
            Expanded(
              child: _NavButton(
                label: s.recsFooterGrowth,
                icon: Icons.spa_outlined,
                onTap: onOpenGrowth,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: Container(
        height: 42.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: palette.cardBackground,
          borderRadius: BorderRadius.circular(100.r),
          border: Border.all(color: palette.cardBorder, width: 1.w),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16.sp, color: palette.accentLight),
            6.w.pw,
            Text(
              label,
              style: AppTextStyles.font13Regular.copyWith(
                fontWeight: FontWeight.w600,
                color: palette.bodyColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
