import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';

/// Reusable insight banner tile supporting semantic directional start accents
/// (`pos` success, `neg` warning, `found` accent) and dashed `info` style.
class InsightBannerTile extends StatelessWidget {
  const InsightBannerTile({
    super.key,
    required this.insight,
  });

  final AnalyticsInsight insight;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    final isDashed = insight.tone == InsightTone.info;
    final Color toneColor = switch (insight.tone) {
      InsightTone.pos => palette.successColor,
      InsightTone.neg => palette.warningColor,
      InsightTone.found => palette.accentLight,
      InsightTone.info => palette.mutedColor,
    };

    final content = IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!isDashed) ...[
            Container(
              width: 3.5.w,
              decoration: BoxDecoration(
                color: toneColor,
                borderRadius: BorderRadius.circular(100.r),
              ),
            ),
            10.w.pw,
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isDashed
                          ? Icons.info_outline_rounded
                          : Icons.lightbulb_outline_rounded,
                      size: 16.sp,
                      color: toneColor,
                    ),
                    6.w.pw,
                    Text(
                      insight.highlight(isAr),
                      style: AppTextStyles.font14Bold.copyWith(
                        color: isDashed ? palette.titleColor : toneColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ],
                ),
                5.h.ph,
                Text(
                  insight.text(isAr),
                  style: AppTextStyles.font13Regular.copyWith(
                    color: palette.bodyColor,
                    height: 1.48,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                4.h.ph,
                Text(
                  insight.source(isAr),
                  style: AppTextStyles.font12Regular.copyWith(
                    fontSize: 11.sp,
                    color: palette.mutedColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (isDashed) {
      return NvioCard(
        style: NvioCardStyle.dashed,
        borderRadius: 14.r,
        padding: EdgeInsets.all(12.w),
        child: content,
      );
    }

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: palette.elevatedSurface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: palette.elevatedBorder, width: 1.w),
      ),
      child: content,
    );
  }
}
