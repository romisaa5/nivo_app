import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/features/analytics/presentation/widgets/insight_banner_tile.dart';
import 'package:nivo/generated/l10n.dart';

/// Card displaying up to 4 highlighted cross-session insights.
class TopInsightsCard extends StatelessWidget {
  const TopInsightsCard({
    super.key,
    required this.insights,
  });

  final List<AnalyticsInsight> insights;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final visible = insights.take(4).toList();

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.analyticsTopInsightsTitle,
            style: AppTextStyles.font18Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          12.h.ph,
          for (int i = 0; i < visible.length; i++) ...[
            StaggeredSpringEntrance(
              index: i,
              child: InsightBannerTile(insight: visible[i]),
            ),
            if (i < visible.length - 1) 10.h.ph,
          ],
        ],
      ),
    );
  }
}
