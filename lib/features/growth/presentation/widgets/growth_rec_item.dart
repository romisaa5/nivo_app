import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/growth/data/models/growth_recommendation_model.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Reusable recommendation item displaying Why, Benefit, How + duration,
/// and quick feedback actions inside [GrowthRecsCard].
class GrowthRecItem extends StatelessWidget {
  const GrowthRecItem({
    super.key,
    required this.item,
    required this.isSaved,
    required this.isHelpful,
    required this.onSaveTap,
    required this.onHelpfulTap,
    required this.onDismissTap,
  });

  final GrowthRecommendationModel item;
  final bool isSaved;
  final bool isHelpful;
  final VoidCallback onSaveTap;
  final VoidCallback onHelpfulTap;
  final VoidCallback onDismissTap;

  String _kindLabel(GrowthRecKind kind, S s) => switch (kind) {
        GrowthRecKind.habit => s.growthRecKindHabit,
        GrowthRecKind.article => s.libraryTypeArticle,
        GrowthRecKind.video => s.libraryTypeVideo,
        GrowthRecKind.book => s.libraryTypeBook,
        GrowthRecKind.technique => s.growthRecKindTechnique,
      };

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: palette.elevatedSurface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: palette.elevatedBorder, width: 1.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            item.localizedTitle(isArabic),
            style: AppTextStyles.font14Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          8.h.ph,
          Wrap(
            spacing: 6.w,
            runSpacing: 6.h,
            children: [
              NvioChip(
                label: _kindLabel(item.kind, s),
                variant: NvioChipVariant.experimental,
              ),
              NvioChip(
                label: item.areaId.title(s),
                variant: NvioChipVariant.neutral,
              ),
              NvioChip(
                label: s.homeDurationMinutes(item.durationMinutes),
                variant: NvioChipVariant.neutral,
              ),
            ],
          ),
          10.h.ph,
          _DetailRow(
            prefix: s.homeRecWhyPrefix,
            body: item.localizedWhy(isArabic),
          ),
          4.h.ph,
          _DetailRow(
            prefix: s.homeRecBenefitPrefix,
            body: item.localizedBenefit(isArabic),
          ),
          4.h.ph,
          _DetailRow(
            prefix: s.homeRecHowPrefix,
            body: item.localizedHow(isArabic),
          ),
          12.h.ph,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              _ActionPill(
                label: s.homeRecSaveLibrary,
                icon: isSaved
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                isActive: isSaved,
                onTap: onSaveTap,
              ),
              _ActionPill(
                label: s.homeRecHelpful,
                icon: isHelpful
                    ? Icons.thumb_up_rounded
                    : Icons.thumb_up_outlined,
                isActive: isHelpful,
                onTap: onHelpfulTap,
              ),
              _ActionPill(
                label: s.homeRecNotSuitable,
                icon: Icons.close_rounded,
                isActive: false,
                onTap: onDismissTap,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.prefix, required this.body});

  final String prefix;
  final String body;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$prefix ',
            style: AppTextStyles.font12Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          TextSpan(
            text: body,
            style: AppTextStyles.font12Regular.copyWith(
              color: palette.bodyColor,
              height: 1.45,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionPill extends StatelessWidget {
  const _ActionPill({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: isActive ? palette.accentSoftFill : palette.cardBackground,
          borderRadius: BorderRadius.circular(100.r),
          border: Border.all(
            color: isActive ? palette.accentBorder : palette.cardBorder,
            width: 1.w,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14.sp,
              color: isActive ? palette.accentLight : palette.mutedColor,
            ),
            5.w.pw,
            Text(
              label,
              style: AppTextStyles.font12SemiBold.copyWith(
                color: isActive ? palette.accentLight : palette.bodyColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
