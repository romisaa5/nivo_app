import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/generated/l10n.dart';

/// Action bridge card connecting detected analytics patterns to
/// [RecommendationsView].
class AnalyticsToRecsCard extends StatelessWidget {
  const AnalyticsToRecsCard({
    super.key,
    required this.patterns,
    required this.onSeeRecommendations,
  });

  final List<DetectedPatternItem> patterns;
  final VoidCallback onSeeRecommendations;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    return NvioCard(
      style: NvioCardStyle.heroGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.analyticsToRecsTitle,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          12.h.ph,
          for (int i = 0; i < patterns.length; i++) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.auto_awesome_outlined,
                  size: 16.sp,
                  color: palette.accentLight,
                ),
                8.w.pw,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        patterns[i].title(isAr),
                        style: AppTextStyles.font13Regular.copyWith(
                          fontWeight: FontWeight.w700,
                          color: palette.titleColor,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                      2.h.ph,
                      Text(
                        patterns[i].detail(isAr),
                        style: AppTextStyles.font12Regular.copyWith(
                          color: palette.mutedColor,
                          height: 1.4,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (i < patterns.length - 1) 10.h.ph,
          ],
          16.h.ph,
          BouncyTap(
            onTap: onSeeRecommendations,
            child: Container(
              height: 44.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: palette.accentPrimary,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Text(
                s.analyticsSeeRecsButton,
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
