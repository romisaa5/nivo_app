import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/utils/app_images.dart';
import 'package:nivo/core/widgets/animated_progress_ring.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/home/data/models/daily_check_in_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Hero card inside the expandable study section showing either the animated
/// productivity ring or a prompt to start the daily check-in.
class ProductivityHeroCard extends StatelessWidget {
  const ProductivityHeroCard({
    super.key,
    required this.checkIn,
    required this.onOpenCheckIn,
  });

  final DailyCheckInModel? checkIn;
  final VoidCallback onOpenCheckIn;

  String _formatHours(double value) {
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toStringAsFixed(1);
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    if (checkIn == null) {
      return NvioCard(
        style: NvioCardStyle.heroGradient,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 58.w,
                  height: 58.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: palette.elevatedSurface,
                  ),
                  child: Image.asset(
                    AppImages.nivoMascot,
                    fit: BoxFit.contain,
                  ),
                ),
                12.w.pw,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8.w,
                        runSpacing: 6.h,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            s.homeProductivityHeroTitle,
                            style: AppTextStyles.font16Bold.copyWith(
                              color: palette.titleColor,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                          NvioChip(
                            label: s.homeExperimentalChip,
                            variant: NvioChipVariant.experimental,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            12.h.ph,
            Text(
              s.homeCheckInEmptyDescription,
              textAlign: TextAlign.start,
              style: AppTextStyles.font13Regular.copyWith(
                color: palette.bodyColor,
                height: 1.5,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            16.h.ph,
            BouncyTap(
              onTap: onOpenCheckIn,
              child: Container(
                height: 46.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: palette.accentPrimary,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Text(
                  s.homeStartCheckInButton,
                  style: AppTextStyles.font14Bold.copyWith(
                    color: palette.onAccent,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final data = checkIn!;
    final Color ringColor;
    final String levelLabel;
    final NvioChipVariant levelVariant;
    if (data.score >= 70) {
      ringColor = palette.successColor;
      levelLabel = s.homeProductivityHigh;
      levelVariant = NvioChipVariant.ok;
    } else if (data.score >= 40) {
      ringColor = palette.warningColor;
      levelLabel = s.homeProductivityMedium;
      levelVariant = NvioChipVariant.warning;
    } else {
      ringColor = palette.errorColor;
      levelLabel = s.homeProductivityLow;
      levelVariant = NvioChipVariant.error;
    }

    return NvioCard(
      style: NvioCardStyle.heroGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              AnimatedProgressRing(
                score: data.score,
                ringColor: ringColor,
              ),
              16.w.pw,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NvioChip(
                      label: s.homeExperimentalChip,
                      variant: NvioChipVariant.experimental,
                    ),
                    8.h.ph,
                    Text(
                      s.homeProductivityHeroTitle,
                      style: AppTextStyles.font16Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                    6.h.ph,
                    NvioChip(label: levelLabel, variant: levelVariant),
                  ],
                ),
              ),
            ],
          ),
          14.h.ph,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              NvioChip(label: s.homeMetricSleep(_formatHours(data.sleepHours))),
              NvioChip(
                label: s.homeMetricStudy(_formatHours(data.plannedStudyHours)),
              ),
              NvioChip(
                label:
                    s.homeMetricPhone(_formatHours(data.phoneHoursYesterday)),
              ),
              NvioChip(label: s.homeMetricStress(data.stressLevel)),
              NvioChip(label: s.homeMetricFocus(data.focusLevel)),
            ],
          ),
          10.h.ph,
          Text(
            s.homeProductivityDisclaimer,
            style: AppTextStyles.font12Regular.copyWith(
              color: palette.mutedColor,
              height: 1.45,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          BouncyTap(
            onTap: onOpenCheckIn,
            child: Container(
              height: 44.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: palette.elevatedSurface,
                borderRadius: BorderRadius.circular(100.r),
                border: Border.all(color: palette.elevatedBorder, width: 1.w),
              ),
              child: Text(
                s.homeEditCheckInButton,
                style: AppTextStyles.font14SemiBold.copyWith(
                  color: palette.bodyColor,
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
