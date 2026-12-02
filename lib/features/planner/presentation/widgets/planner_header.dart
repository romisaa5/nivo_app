import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/utils/app_images.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/generated/l10n.dart';

/// Header for Planner ("المخطط") with calm subtitle and compact actions
/// ("Ask Nevo" pill + `+ Add` button).
class PlannerHeader extends StatelessWidget {
  const PlannerHeader({
    super.key,
    required this.onTalkToNevo,
    required this.onAddTap,
  });

  final VoidCallback onTalkToNevo;
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          s.plannerTitle,
          style: AppTextStyles.font24Bold.copyWith(
            color: palette.titleColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        4.h.ph,
        Text(
          s.plannerSubtitle,
          style: AppTextStyles.font13Regular.copyWith(
            color: palette.mutedColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        12.h.ph,
        Row(
          children: [
            BouncyTap(
              onTap: onTalkToNevo,
              child: Container(
                padding: EdgeInsetsDirectional.fromSTEB(8.w, 6.h, 12.w, 6.h),
                decoration: BoxDecoration(
                  color: palette.cardBackground,
                  borderRadius: BorderRadius.circular(100.r),
                  border: Border.all(color: palette.cardBorder, width: 1.w),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 22.w,
                      height: 22.w,
                      padding: EdgeInsets.all(2.w),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: palette.elevatedSurface,
                      ),
                      child: Image.asset(
                        AppImages.nivoMascot,
                        fit: BoxFit.contain,
                      ),
                    ),
                    6.w.pw,
                    Text(
                      s.plannerTalkToNevo,
                      style: AppTextStyles.font12SemiBold.copyWith(
                        color: palette.bodyColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            BouncyTap(
              onTap: onAddTap,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: palette.accentPrimary,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Text(
                  s.plannerAddButton,
                  style: AppTextStyles.font13Regular.copyWith(
                    fontWeight: FontWeight.w700,
                    color: palette.onAccent,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
