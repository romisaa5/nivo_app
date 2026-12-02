import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/generated/l10n.dart';

/// 3-column comparison grid (Focus, Goals, Duration: Earlier <- Last 10).
class RecentVsEarlierCard extends StatelessWidget {
  const RecentVsEarlierCard({
    super.key,
    required this.items,
  });

  final List<PeriodComparisonStat> items;

  String _titleFor(String key, S s) => switch (key) {
        'focus' => s.analyticsCompFocus,
        'goals' => s.analyticsCompGoals,
        _ => s.analyticsCompDuration,
      };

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
          Row(
            children: [
              Expanded(
                child: Text(
                  s.analyticsRecentComparisonTitle,
                  style: AppTextStyles.font16Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              Text(
                s.analyticsRecentSubtitle,
                style: AppTextStyles.font12Regular.copyWith(
                  color: palette.mutedColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ],
          ),
          14.h.ph,
          Row(
            children: [
              for (int i = 0; i < items.length; i++) ...[
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      color: palette.elevatedSurface,
                      borderRadius: BorderRadius.circular(14.r),
                      border:
                          Border.all(color: palette.elevatedBorder, width: 1.w),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _titleFor(items[i].labelKey, s),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.font12SemiBold.copyWith(
                            color: palette.mutedColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                        6.h.ph,
                        Text(
                          items[i].recentValue,
                          style: AppTextStyles.font18Bold.copyWith(
                            color: palette.titleColor,
                          ),
                        ),
                        2.h.ph,
                        Text(
                          '${items[i].earlierValue} →',
                          style: AppTextStyles.font12Regular.copyWith(
                            fontSize: 11.sp,
                            color: palette.mutedColor,
                          ),
                        ),
                        8.h.ph,
                        NvioChip(
                          label: items[i].delta(isAr),
                          variant: items[i].isPositive
                              ? NvioChipVariant.ok
                              : NvioChipVariant.warning,
                          fontSize: 11.sp,
                        ),
                      ],
                    ),
                  ),
                ),
                if (i < items.length - 1) 8.w.pw,
              ],
            ],
          ),
        ],
      ),
    );
  }
}
