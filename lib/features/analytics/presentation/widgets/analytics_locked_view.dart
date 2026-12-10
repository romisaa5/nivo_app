import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/floating_mascot.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/analytics/data/services/analytics_calculator.dart';
import 'package:nivo/generated/l10n.dart';

/// Locked state (< 20 sessions) displaying Nevo, progress toward unlocking,
/// primary Start Session CTA, and 4 preview feature rows.
class AnalyticsLockedView extends StatelessWidget {
  const AnalyticsLockedView({
    super.key,
    required this.currentSessions,
    required this.onStartSession,
  });

  final int currentSessions;
  final VoidCallback onStartSession;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    const target = AnalyticsCalculator.unlockThreshold;
    final ratio = (currentSessions / target).clamp(0.0, 1.0);

    final previews = [
      (
        icon: Icons.show_chart_rounded,
        title: s.analyticsPreviewTrendTitle,
        desc: s.analyticsPreviewTrendDesc,
      ),
      (
        icon: Icons.schedule_rounded,
        title: s.analyticsPreviewTimeTitle,
        desc: s.analyticsPreviewTimeDesc,
      ),
      (
        icon: Icons.timer_outlined,
        title: s.analyticsPreviewDurTitle,
        desc: s.analyticsPreviewDurDesc,
      ),
      (
        icon: Icons.psychology_alt_outlined,
        title: s.analyticsPreviewFacTitle,
        desc: s.analyticsPreviewFacDesc,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StaggeredSpringEntrance(
          index: 0,
          child: NvioCard(
            style: NvioCardStyle.heroGradient,
            child: Column(
              children: [
                const FloatingMascot(size: 92),
                14.h.ph,
                NvioChip(
                  label: s.analyticsLockedBadge,
                  variant: NvioChipVariant.warning,
                ),
                10.h.ph,
                Text(
                  s.analyticsLockedProgress(currentSessions, target),
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                12.h.ph,
                Container(
                  height: 9.h,
                  decoration: BoxDecoration(
                    color: palette.elevatedSurface,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: ratio),
                    duration: disableAnimations
                        ? Duration.zero
                        : const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    builder: (context, val, _) => Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FractionallySizedBox(
                        widthFactor: val,
                        child: Container(
                          decoration: BoxDecoration(
                            color: palette.accentPrimary,
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                12.h.ph,
                Text(
                  s.analyticsLockedBody,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.font13Regular.copyWith(
                    color: palette.bodyColor,
                    height: 1.55,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                16.h.ph,
                BouncyTap(
                  onTap: onStartSession,
                  child: Container(
                    height: 46.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: palette.accentPrimary,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Text(
                      s.homeStartNewSessionButton,
                      style: AppTextStyles.font14Bold.copyWith(
                        color: palette.onAccent,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        14.h.ph,
        StaggeredSpringEntrance(
          index: 1,
          child: NvioCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  s.analyticsLockedPreviewTitle,
                  style: AppTextStyles.font16Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                12.h.ph,
                for (int i = 0; i < previews.length; i++) ...[
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: palette.elevatedSurface,
                      borderRadius: BorderRadius.circular(14.r),
                      border:
                          Border.all(color: palette.elevatedBorder, width: 1.w),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          previews[i].icon,
                          size: 20.sp,
                          color: palette.accentLight,
                        ),
                        10.w.pw,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                previews[i].title,
                                style: AppTextStyles.font13Regular.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: palette.titleColor,
                                  letterSpacing: isRtl ? 0 : null,
                                ),
                              ),
                              2.h.ph,
                              Text(
                                previews[i].desc,
                                style: AppTextStyles.font12Regular.copyWith(
                                  color: palette.mutedColor,
                                  height: 1.4,
                                  letterSpacing: isRtl ? 0 : null,
                                ),
                              ),
                            ],
                          ),
                        ),
                        6.w.pw,
                        Icon(
                          Icons.lock_outline_rounded,
                          size: 16.sp,
                          color: palette.mutedColor,
                        ),
                      ],
                    ),
                  ),
                  if (i < previews.length - 1) 10.h.ph,
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
