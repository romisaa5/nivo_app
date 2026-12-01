import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/home/data/models/recommendation_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Compact card presenting up to 2 pre-session recommendations.
class PreSessionRecCard extends StatelessWidget {
  const PreSessionRecCard({
    super.key,
    required this.recommendations,
    required this.onItemTap,
  });

  final List<RecommendationModel> recommendations;
  final ValueChanged<RecommendationModel> onItemTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final items = recommendations.take(2).toList();

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.focusPreRecTitle,
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              8.w.pw,
              NvioChip(
                label: s.focusPreRecChip,
                variant: NvioChipVariant.experimental,
              ),
            ],
          ),
          12.h.ph,
          for (int i = 0; i < items.length; i++) ...[
            _PreRecRow(
              item: items[i],
              accentColor: i == 0 ? palette.accentLight : palette.infoColor,
              onTap: () => onItemTap(items[i]),
            ),
            if (i < items.length - 1) 10.h.ph,
          ],
        ],
      ),
    );
  }
}

class _PreRecRow extends StatelessWidget {
  const _PreRecRow({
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
              width: 36.w,
              height: 36.w,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(item.icon, size: 19.sp, color: accentColor),
            ),
            10.w.pw,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.categoryLabel,
                    style: AppTextStyles.font12SemiBold.copyWith(
                      fontSize: 11.sp,
                      color: accentColor,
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
                    item.howText,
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
