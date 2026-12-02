import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/growth/data/models/growth_recommendation_model.dart';
import 'package:nivo/features/growth/presentation/widgets/growth_rec_item.dart';
import 'package:nivo/generated/l10n.dart';

/// Card displaying up to 2 tailored recommendations with animated removal
/// transitions and quick-nav footer links.
class GrowthRecsCard extends StatelessWidget {
  const GrowthRecsCard({
    super.key,
    required this.recommendations,
    required this.savedIds,
    required this.helpfulIds,
    required this.onSaveTap,
    required this.onHelpfulTap,
    required this.onDismissTap,
    required this.onAllRecsTap,
    required this.onAnalyticsTap,
  });

  final List<GrowthRecommendationModel> recommendations;
  final Set<String> savedIds;
  final Set<String> helpfulIds;
  final ValueChanged<GrowthRecommendationModel> onSaveTap;
  final ValueChanged<GrowthRecommendationModel> onHelpfulTap;
  final ValueChanged<GrowthRecommendationModel> onDismissTap;
  final VoidCallback onAllRecsTap;
  final VoidCallback onAnalyticsTap;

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
            s.growthRecsTitle,
            style: AppTextStyles.font18Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          12.h.ph,
          AnimatedSize(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            alignment: AlignmentDirectional.topCenter,
            child: AnimatedSwitcher(
              duration: disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 240),
              child: recommendations.isEmpty
                  ? Padding(
                      key: const ValueKey('empty_recs'),
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      child: Text(
                        s.growthRecsEmpty,
                        style: AppTextStyles.font13Regular.copyWith(
                          color: palette.mutedColor,
                          height: 1.45,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                    )
                  : Column(
                      key: ValueKey<String>(
                        recommendations.map((e) => e.id).join(','),
                      ),
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (int i = 0; i < recommendations.length; i++) ...[
                          GrowthRecItem(
                            key: ValueKey<String>(recommendations[i].id),
                            item: recommendations[i],
                            isSaved: savedIds.contains(recommendations[i].id),
                            isHelpful:
                                helpfulIds.contains(recommendations[i].id),
                            onSaveTap: () => onSaveTap(recommendations[i]),
                            onHelpfulTap: () =>
                                onHelpfulTap(recommendations[i]),
                            onDismissTap: () =>
                                onDismissTap(recommendations[i]),
                          ),
                          if (i < recommendations.length - 1) 10.h.ph,
                        ],
                      ],
                    ),
            ),
          ),
          14.h.ph,
          Row(
            children: [
              Expanded(
                child: _FooterNavButton(
                  label: s.growthRecsAllButton,
                  icon: Icons.auto_awesome_outlined,
                  onTap: onAllRecsTap,
                ),
              ),
              10.w.pw,
              Expanded(
                child: _FooterNavButton(
                  label: s.growthRecsAnalyticsButton,
                  icon: Icons.insights_rounded,
                  onTap: onAnalyticsTap,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FooterNavButton extends StatelessWidget {
  const _FooterNavButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: Container(
        height: 40.h,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: palette.cardBackground,
          borderRadius: BorderRadius.circular(100.r),
          border: Border.all(color: palette.elevatedBorder, width: 1.w),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15.sp, color: palette.accentLight),
            6.w.pw,
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.font12SemiBold.copyWith(
                  color: palette.bodyColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
