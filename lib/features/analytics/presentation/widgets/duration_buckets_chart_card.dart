import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/features/analytics/presentation/widgets/insight_banner_tile.dart';
import 'package:nivo/generated/l10n.dart';

/// Paired vertical bar chart (`<30`, `30-59`, `60-89`, `90+`) comparing Focus
/// and Goal completion % side-by-side.
class DurationBucketsChartCard extends StatelessWidget {
  const DurationBucketsChartCard({
    super.key,
    required this.buckets,
    required this.insights,
  });

  final List<DurationBucketStat> buckets;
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
            s.analyticsDurationBucketsTitle,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          10.h.ph,
          Row(
            children: [
              _BarKey(color: palette.accentLight, label: s.analyticsCompFocus),
              14.w.pw,
              _BarKey(color: palette.successColor, label: s.analyticsCompGoals),
            ],
          ),
          14.h.ph,
          SizedBox(
            height: 142.h,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (int i = 0; i < buckets.length; i++)
                  Expanded(
                    child: _BucketPairColumn(
                      item: buckets[i],
                      index: i,
                      disableAnimations: disableAnimations,
                    ),
                  ),
              ],
            ),
          ),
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

class _BarKey extends StatelessWidget {
  const _BarKey({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10.w,
          height: 10.w,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3.r),
          ),
        ),
        6.w.pw,
        Text(
          label,
          style: AppTextStyles.font12Regular.copyWith(
            color: palette.mutedColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ],
    );
  }
}

class _BucketPairColumn extends StatelessWidget {
  const _BucketPairColumn({
    required this.item,
    required this.index,
    required this.disableAnimations,
  });

  final DurationBucketStat item;
  final int index;
  final bool disableAnimations;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final focusFactor = (item.avgFocus / 5.0).clamp(0.08, 1.0);
    final goalFactor = (item.goalPct / 100.0).clamp(0.08, 1.0);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            '${item.avgFocus.toStringAsFixed(1)} · ${item.goalPct}%',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.font12Regular.copyWith(
              fontSize: 10.sp,
              color: palette.mutedColor,
            ),
          ),
          6.h.ph,
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _AnimatedVBar(
                  factor: focusFactor,
                  color: palette.accentLight,
                  delayMs: index * 60,
                  disableAnimations: disableAnimations,
                ),
                4.w.pw,
                _AnimatedVBar(
                  factor: goalFactor,
                  color: palette.successColor,
                  delayMs: (index * 60) + 50,
                  disableAnimations: disableAnimations,
                ),
              ],
            ),
          ),
          6.h.ph,
          Text(
            item.label(isAr),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.font12Regular.copyWith(
              fontSize: 11.sp,
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedVBar extends StatelessWidget {
  const _AnimatedVBar({
    required this.factor,
    required this.color,
    required this.delayMs,
    required this.disableAnimations,
  });

  final double factor;
  final Color color;
  final int delayMs;
  final bool disableAnimations;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 14.w,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(
            begin: disableAnimations ? factor : 0.0,
            end: factor,
          ),
          duration: disableAnimations
              ? Duration.zero
              : Duration(milliseconds: 380 + delayMs),
          curve: Curves.easeOutCubic,
          builder: (context, val, _) => FractionallySizedBox(
            heightFactor: val.clamp(0.06, 1.0),
            child: Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6.r),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
