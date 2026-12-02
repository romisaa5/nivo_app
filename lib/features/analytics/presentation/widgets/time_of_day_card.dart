import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/features/analytics/presentation/widgets/insight_banner_tile.dart';
import 'package:nivo/generated/l10n.dart';

/// 4 period rows (`الصبح`, `بعد الضهر`, `المسا`, `بالليل`) with animated
/// focus and goal bars, peak badge, and dashed dimmed styling when < 5.
class TimeOfDayCard extends StatelessWidget {
  const TimeOfDayCard({
    super.key,
    required this.periods,
    required this.insights,
  });

  final List<TimeOfDayStat> periods;
  final List<AnalyticsInsight> insights;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.analyticsTimeOfDayTitle,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          for (int i = 0; i < periods.length; i++) ...[
            _PeriodRow(
              item: periods[i],
              index: i,
              disableAnimations: disableAnimations,
            ),
            if (i < periods.length - 1) 10.h.ph,
          ],
          if (insights.isNotEmpty) ...[
            14.h.ph,
            for (int i = 0; i < insights.length; i++) ...[
              InsightBannerTile(insight: insights[i]),
              if (i < insights.length - 1) 8.h.ph,
            ],
          ],
        ],
      ),
    );
  }
}

class _PeriodRow extends StatelessWidget {
  const _PeriodRow({
    required this.item,
    required this.index,
    required this.disableAnimations,
  });

  final TimeOfDayStat item;
  final int index;
  final bool disableAnimations;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final focusRatio = (item.avgFocus / 5.0).clamp(0.0, 1.0);
    final goalPct = (item.goalRate * 100).round();

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${item.title(isAr)} · ${item.hours(isAr)}',
                style: AppTextStyles.font13Regular.copyWith(
                  fontWeight: FontWeight.w700,
                  color: item.hasLowSample
                      ? palette.mutedColor
                      : palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
            if (item.isBest)
              NvioChip(
                label: s.analyticsBestPeriodChip,
                variant: NvioChipVariant.ok,
                fontSize: 10.5.sp,
              )
            else if (item.hasLowSample)
              NvioChip(
                label: s.analyticsLowSampleHint,
                variant: NvioChipVariant.neutral,
                fontSize: 10.5.sp,
              )
            else
              Text(
                s.analyticsSessionsShort(item.sessionCount),
                style: AppTextStyles.font12Regular.copyWith(
                  color: palette.mutedColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
          ],
        ),
        10.h.ph,
        _AnimatedMetricBar(
          label: '${item.avgFocus.toStringAsFixed(1)} / 5',
          ratio: focusRatio,
          color: item.hasLowSample
              ? palette.mutedColor
              : (item.isBest ? palette.successColor : palette.accentLight),
          delayMs: index * 70,
          disableAnimations: disableAnimations,
        ),
        6.h.ph,
        _AnimatedMetricBar(
          label: s.analyticsGoalLabel(goalPct),
          ratio: item.goalRate.clamp(0.0, 1.0),
          color: item.hasLowSample ? palette.mutedColor : palette.infoColor,
          delayMs: (index * 70) + 60,
          disableAnimations: disableAnimations,
        ),
      ],
    );

    if (item.hasLowSample) {
      return Opacity(
        opacity: 0.72,
        child: NvioCard(
          style: NvioCardStyle.dashed,
          borderRadius: 14.r,
          padding: EdgeInsets.all(12.w),
          child: body,
        ),
      );
    }

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: palette.elevatedSurface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: item.isBest
              ? palette.successColor.withValues(alpha: 0.45)
              : palette.elevatedBorder,
          width: 1.w,
        ),
      ),
      child: body,
    );
  }
}

class _AnimatedMetricBar extends StatelessWidget {
  const _AnimatedMetricBar({
    required this.label,
    required this.ratio,
    required this.color,
    required this.delayMs,
    required this.disableAnimations,
  });

  final String label;
  final double ratio;
  final Color color;
  final int delayMs;
  final bool disableAnimations;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Row(
      children: [
        Expanded(
          child: Container(
            height: 7.h,
            decoration: BoxDecoration(
              color: palette.cardBackground,
              borderRadius: BorderRadius.circular(100.r),
            ),
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(
                begin: disableAnimations ? ratio : 0.0,
                end: ratio,
              ),
              duration: disableAnimations
                  ? Duration.zero
                  : Duration(milliseconds: 420 + delayMs),
              curve: Curves.easeOutCubic,
              builder: (context, val, _) => Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: val.clamp(0.04, 1.0),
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
        ),
        10.w.pw,
        SizedBox(
          width: 68.w,
          child: Text(
            label,
            textAlign: TextAlign.end,
            style: AppTextStyles.font12Regular.copyWith(
              fontSize: 11.sp,
              color: palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
      ],
    );
  }
}
