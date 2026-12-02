import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';
import 'package:nivo/features/recommendations/data/models/rich_recommendation_model.dart';
import 'package:nivo/features/recommendations/presentation/widgets/recommendation_card.dart';
import 'package:nivo/features/recommendations/presentation/widgets/show_more_recs_button.dart';
import 'package:nivo/generated/l10n.dart';

/// Feed list displaying filtered recommendations, Load More pagination, or a
/// calm empty state card when all items in the category were reviewed.
class RecsFeedSection extends StatelessWidget {
  const RecsFeedSection({
    super.key,
    required this.items,
    required this.selectedInterests,
    required this.preferredLevel,
    required this.remainingCount,
    required this.onReact,
    required this.onShowMore,
  });

  final List<RichRecommendationModel> items;
  final Set<String> selectedInterests;
  final RecLevel? preferredLevel;
  final int remainingCount;
  final void Function(RichRecommendationModel item, RecInteractionType action)
      onReact;
  final VoidCallback onShowMore;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    if (items.isEmpty) {
      return NvioCard(
        style: NvioCardStyle.dashed,
        child: Column(
          children: [
            Text(
              s.recsEmptyTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.font14Bold.copyWith(
                color: palette.titleColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            6.h.ph,
            Text(
              s.recsEmptyResetHint,
              textAlign: TextAlign.center,
              style: AppTextStyles.font12Regular.copyWith(
                color: palette.mutedColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int i = 0; i < items.length; i++) ...[
          StaggeredSpringEntrance(
            index: i,
            child: RecommendationCard(
              key: ValueKey<String>(items[i].id),
              item: items[i],
              matchPercent: items[i].computedMatchPercent(
                activeInterests: selectedInterests,
                preferredLevel: preferredLevel,
              ),
              onReact: (action) => onReact(items[i], action),
            ),
          ),
          if (i < items.length - 1) 12.h.ph,
        ],
        if (remainingCount > 0) ...[
          14.h.ph,
          ShowMoreRecsButton(
            remainingCount: remainingCount,
            onTap: onShowMore,
          ),
        ],
      ],
    );
  }
}
