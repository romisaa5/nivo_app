import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/features/analytics/presentation/widgets/insight_banner_tile.dart';
import 'package:nivo/generated/l10n.dart';

/// 2-column condition comparisons (Phone, Caffeine, Hunger) + factor insights.
class SessionConditionsComparisonCard extends StatelessWidget {
  const SessionConditionsComparisonCard({
    super.key,
    required this.comparisons,
    required this.insights,
  });

  final List<ConditionComparisonStat> comparisons;
  final List<AnalyticsInsight> insights;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.analyticsConditionsTitle,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          for (int i = 0; i < comparisons.length; i++) ...[
            Text(
              comparisons[i].title(isAr),
              style: AppTextStyles.font13Regular.copyWith(
                fontWeight: FontWeight.w700,
                color: palette.bodyColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            8.h.ph,
            Row(
              children: [
                Expanded(
                  child: _ConditionTile(
                    label: comparisons[i].leftLabel(isAr),
                    metric: comparisons[i].leftMetric(isAr),
                    sub: comparisons[i].leftSub(isAr),
                    isHighlighted: !comparisons[i].rightIsBetter,
                  ),
                ),
                8.w.pw,
                Expanded(
                  child: _ConditionTile(
                    label: comparisons[i].rightLabel(isAr),
                    metric: comparisons[i].rightMetric(isAr),
                    sub: comparisons[i].rightSub(isAr),
                    isHighlighted: comparisons[i].rightIsBetter,
                  ),
                ),
              ],
            ),
            if (i < comparisons.length - 1) 14.h.ph,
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

class _ConditionTile extends StatelessWidget {
  const _ConditionTile({
    required this.label,
    required this.metric,
    required this.sub,
    required this.isHighlighted,
  });

  final String label;
  final String metric;
  final String sub;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isHighlighted ? palette.accentSoftFill : palette.elevatedSurface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isHighlighted ? palette.accentBorder : palette.elevatedBorder,
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.font12SemiBold.copyWith(
              color: isHighlighted ? palette.accentLight : palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          4.h.ph,
          Text(
            metric,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
            ),
          ),
          2.h.ph,
          Text(
            sub,
            style: AppTextStyles.font12Regular.copyWith(
              fontSize: 11.sp,
              color: palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ),
    );
  }
}
