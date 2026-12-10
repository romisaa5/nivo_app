import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/animated_progress_ring.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/recommendations/data/mock_recommendations_data.dart';
import 'package:nivo/generated/l10n.dart';

/// Compact hero summary card showing data confidence status, Today's Estimate
/// mini animated ring (or Check-in CTA), and expandable Top Interests / Needs bars.
class RecsProfileSummaryCard extends StatelessWidget {
  const RecsProfileSummaryCard({
    super.key,
    required this.sessionCount,
    required this.todayScore,
    required this.selectedInterests,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onStartCheckIn,
  });

  final int sessionCount;
  final int? todayScore;
  final Set<String> selectedInterests;
  final bool isExpanded;
  final VoidCallback onToggleExpand;
  final VoidCallback onStartCheckIn;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final disableAnim = MediaQuery.disableAnimationsOf(context);

    final (String statusLabel, NvioChipVariant variant) = sessionCount >= 20
        ? (s.recsDataGoodChip, NvioChipVariant.ok)
        : (sessionCount > 0
            ? (s.recsDataStarterChip, NvioChipVariant.experimental)
            : (s.recsDataNoSessionsChip, NvioChipVariant.neutral));

    final chosenTopics = MockRecommendationsData.allTopics
        .where((t) => selectedInterests.contains(t.id))
        .toList();

    return NvioCard(
      style: NvioCardStyle.heroGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6.w,
                      runSpacing: 6.h,
                      children: [
                        NvioChip(label: statusLabel, variant: variant),
                        NvioChip(
                          label: s.homeSessionMockChip,
                          variant: NvioChipVariant.neutral,
                        ),
                      ],
                    ),
                    10.h.ph,
                    Text(
                      s.recsTodayEstimateLabel,
                      style: AppTextStyles.font16Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                    4.h.ph,
                    BouncyTap(
                      onTap: onToggleExpand,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            s.recsDetailsToggle,
                            style: AppTextStyles.font12SemiBold.copyWith(
                              color: palette.accentLight,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                          4.w.pw,
                          AnimatedRotation(
                            turns: isExpanded ? 0.5 : 0.0,
                            duration: disableAnim
                                ? Duration.zero
                                : const Duration(milliseconds: 220),
                            child: Icon(
                              Icons.keyboard_arrow_down_rounded,
                              size: 16.sp,
                              color: palette.accentLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              12.w.pw,
              if (todayScore != null)
                AnimatedProgressRing(
                  score: todayScore!,
                  ringColor: todayScore! >= 70
                      ? palette.successColor
                      : (todayScore! >= 40
                          ? palette.warningColor
                          : palette.errorColor),
                  size: 66,
                  strokeWidth: 6,
                )
              else
                BouncyTap(
                  onTap: onStartCheckIn,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 9.h,
                    ),
                    decoration: BoxDecoration(
                      color: palette.accentPrimary,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Text(
                      s.recsStartCheckInCta,
                      style: AppTextStyles.font12Bold.copyWith(
                        color: palette.onAccent,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          AnimatedSize(
            duration: disableAnim
                ? Duration.zero
                : const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            alignment: AlignmentDirectional.topCenter,
            child: isExpanded
                ? Padding(
                    padding: EdgeInsetsDirectional.only(top: 14.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Divider(color: palette.dividerColor, height: 1),
                        12.h.ph,
                        if (chosenTopics.isNotEmpty) ...[
                          Text(
                            s.recsTopInterestsTitle,
                            style: AppTextStyles.font12Bold.copyWith(
                              color: palette.titleColor,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                          8.h.ph,
                          for (int i = 0;
                              i < chosenTopics.take(3).length;
                              i++) ...[
                            _SignalBarRow(
                              label: chosenTopics[i].label(isAr),
                              strength: (0.9 - (i * 0.14)).clamp(0.4, 1.0),
                              sourceLabel: isAr ? 'اهتماماتك' : 'Interests',
                              color: palette.accentLight,
                              disableAnimations: disableAnim,
                            ),
                            8.h.ph,
                          ],
                          6.h.ph,
                        ],
                        Text(
                          s.recsCurrentNeedsTitle,
                          style: AppTextStyles.font12Bold.copyWith(
                            color: palette.titleColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                        8.h.ph,
                        for (int i = 0;
                            i < MockRecommendationsData.currentNeeds.length;
                            i++) ...[
                          _SignalBarRow(
                            label: MockRecommendationsData.currentNeeds[i]
                                .label(isAr),
                            strength:
                                MockRecommendationsData.currentNeeds[i].strength,
                            sourceLabel: MockRecommendationsData.currentNeeds[i]
                                .source(isAr),
                            color: palette.warningColor,
                            disableAnimations: disableAnim,
                          ),
                          if (i < MockRecommendationsData.currentNeeds.length - 1)
                            8.h.ph,
                        ],
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _SignalBarRow extends StatelessWidget {
  const _SignalBarRow({
    required this.label,
    required this.strength,
    required this.sourceLabel,
    required this.color,
    required this.disableAnimations,
  });

  final String label;
  final double strength;
  final String sourceLabel;
  final Color color;
  final bool disableAnimations;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.font12SemiBold.copyWith(
                  color: palette.bodyColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
            NvioChip(
              label: sourceLabel,
              variant: NvioChipVariant.neutral,
              fontSize: 10.sp,
            ),
          ],
        ),
        5.h.ph,
        Container(
          height: 6.h,
          decoration: BoxDecoration(
            color: palette.elevatedSurface,
            borderRadius: BorderRadius.circular(100.r),
          ),
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(
              begin: disableAnimations ? strength : 0.0,
              end: strength,
            ),
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 420),
            curve: Curves.easeOutCubic,
            builder: (context, val, _) => Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: val.clamp(0.08, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
