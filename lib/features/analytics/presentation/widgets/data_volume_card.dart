import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/analytics/data/services/analytics_calculator.dart';
import 'package:nivo/generated/l10n.dart';

/// Unlocked hero card summarizing sample size, confidence badge, and progress
/// toward the 40-session high-confidence baseline.
class DataVolumeCard extends StatelessWidget {
  const DataVolumeCard({
    super.key,
    required this.sessionCount,
    this.startDateLabel,
    this.showMockChip = false,
  });

  final int sessionCount;
  final String? startDateLabel;
  final bool showMockChip;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final isGood = sessionCount >= AnalyticsCalculator.highConfidenceTarget;
    final progress =
        (sessionCount / AnalyticsCalculator.highConfidenceTarget).clamp(0.0, 1.0);
    final effectiveDateLabel =
        startDateLabel ?? (isAr ? 'اليوم' : 'Today');

    return NvioCard(
      style: NvioCardStyle.heroGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8.w,
            runSpacing: 6.h,
            children: [
              NvioChip(
                label: isGood
                    ? s.analyticsDataGoodChip
                    : s.analyticsDataStarterChip,
                variant:
                    isGood ? NvioChipVariant.ok : NvioChipVariant.experimental,
              ),
              if (showMockChip)
                NvioChip(
                  label: s.homeSessionMockChip,
                  variant: NvioChipVariant.neutral,
                ),
            ],
          ),
          12.h.ph,
          Text(
            s.analyticsDataCountSubtitle(
              sessionCount,
              effectiveDateLabel,
            ),
            style: AppTextStyles.font18Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          12.h.ph,
          Container(
            height: 8.h,
            decoration: BoxDecoration(
              color: palette.elevatedSurface,
              borderRadius: BorderRadius.circular(100.r),
            ),
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: progress),
              duration: disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 520),
              curve: Curves.easeOutCubic,
              builder: (context, val, _) => Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: val,
                  child: Container(
                    decoration: BoxDecoration(
                      color: isGood
                          ? palette.successColor
                          : palette.accentPrimary,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                  ),
                ),
              ),
            ),
          ),
          10.h.ph,
          Text(
            s.analyticsAccuracyNote,
            style: AppTextStyles.font12Regular.copyWith(
              color: palette.mutedColor,
              height: 1.45,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ),
    );
  }
}
