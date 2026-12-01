import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/home/data/models/recommendation_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Compact teaser card displaying up to 3 categorized daily recommendations.
class TodayRecsTeaserCard extends StatelessWidget {
  const TodayRecsTeaserCard({
    super.key,
    required this.recommendations,
    required this.onItemTap,
    required this.onAllRecsTap,
  });

  final List<RecommendationModel> recommendations;
  final ValueChanged<RecommendationModel> onItemTap;
  final VoidCallback onAllRecsTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final visible = recommendations.take(3).toList();

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.homeTodayRecsTitle,
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              8.w.pw,
              NvioChip(
                label: s.homeNewChip,
                variant: NvioChipVariant.experimental,
              ),
            ],
          ),
          4.h.ph,
          Text(
            s.homeTodayRecsSubtitle,
            style: AppTextStyles.font13Regular.copyWith(
              color: palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          for (int i = 0; i < visible.length; i++) ...[
            StaggeredSpringEntrance(
              index: i,
              child: _CompactRecRow(
                item: visible[i],
                accentColor: switch (i) {
                  0 => palette.accentLight,
                  1 => palette.infoColor,
                  _ => palette.successColor,
                },
                onTap: () => onItemTap(visible[i]),
              ),
            ),
            if (i < visible.length - 1) 10.h.ph,
          ],
          16.h.ph,
          BouncyTap(
            onTap: onAllRecsTap,
            child: Container(
              height: 46.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: palette.accentPrimary,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Text(
                s.homeAllRecsButton,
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
}

class _CompactRecRow extends StatelessWidget {
  const _CompactRecRow({
    required this.item,
    required this.accentColor,
    required this.onTap,
  });

  final RecommendationModel item;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: palette.elevatedSurface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: palette.elevatedBorder, width: 1.w),
        ),
        child: Row(
          children: [
            Container(
              width: 38.w,
              height: 38.w,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(item.icon, size: 20.sp, color: accentColor),
            ),
            12.w.pw,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.categoryLabel,
                    style: AppTextStyles.font12Regular.copyWith(
                      fontSize: 11.sp,
                      color: accentColor,
                      fontWeight: FontWeight.w600,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.font14Bold.copyWith(
                      color: palette.titleColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                  Text(
                    item.whyText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.font12Regular.copyWith(
                      color: palette.mutedColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
