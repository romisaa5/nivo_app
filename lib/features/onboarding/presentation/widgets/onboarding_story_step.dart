import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/generated/l10n.dart';

/// Step 1: Calm "How We Work Together" explanation with staggered paragraphs.
class OnboardingStoryStep extends StatelessWidget {
  const OnboardingStoryStep({
    super.key,
    required this.onContinue,
  });

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final paragraphs = [
      s.onboardingWorkParagraph1,
      s.onboardingWorkParagraph2,
      s.onboardingWorkParagraph3,
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          s.onboardingWorkTitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.font20Bold.copyWith(
            color: palette.titleColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        20.h.ph,
        for (int i = 0; i < paragraphs.length; i++) ...[
          StaggeredSpringEntrance(
            index: i,
            stepDelayMs: 80,
            durationMs: 360,
            slideBegin: 0.08,
            scaleBegin: 0.98,
            child: Container(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 14.w,
                vertical: 12.h,
              ),
              decoration: BoxDecoration(
                color: palette.elevatedSurface,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: palette.elevatedBorder, width: 1.w),
              ),
              child: Text(
                paragraphs[i],
                textAlign: TextAlign.center,
                style: AppTextStyles.font14Regular.copyWith(
                  color: palette.bodyColor,
                  height: 1.6,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ),
          10.h.ph,
        ],
        4.h.ph,
        StaggeredSpringEntrance(
          index: 3,
          stepDelayMs: 80,
          durationMs: 360,
          slideBegin: 0.08,
          scaleBegin: 0.98,
          child: Text(
            s.onboardingWorkDemoNote,
            textAlign: TextAlign.center,
            style: AppTextStyles.font12Regular.copyWith(
              color: palette.mutedColor,
              height: 1.55,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
        24.h.ph,
        Center(
          child: BouncyTap(
            onTap: onContinue,
            child: Container(
              constraints: BoxConstraints(minWidth: 200.w),
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 28.w,
                vertical: 14.h,
              ),
              decoration: BoxDecoration(
                color: palette.accentPrimary,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Text(
                s.onboardingWorkContinueButton,
                textAlign: TextAlign.center,
                style: AppTextStyles.font14Bold.copyWith(
                  color: palette.onAccent,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
