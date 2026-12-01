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

/// Next-step recommendation teaser and final navigation actions on the
/// Session Summary screen.
class NextStepRecCard extends StatelessWidget {
  const NextStepRecCard({
    super.key,
    required this.recommendation,
    required this.onHomeTap,
    required this.onNewSessionTap,
    required this.onHistoryTap,
  });

  final RecommendationModel recommendation;
  final VoidCallback onHomeTap;
  final VoidCallback onNewSessionTap;
  final VoidCallback onHistoryTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NvioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      s.focusNextStepTitle,
                      style: AppTextStyles.font18Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                  NvioChip(
                    label: recommendation.typeLabel,
                    variant: NvioChipVariant.experimental,
                  ),
                ],
              ),
              10.h.ph,
              Text(
                recommendation.title,
                style: AppTextStyles.font16Bold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
              4.h.ph,
              Text(
                recommendation.howText,
                style: AppTextStyles.font13Regular.copyWith(
                  color: palette.bodyColor,
                  height: 1.5,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ],
          ),
        ),
        16.h.ph,
        Row(
          children: [
            Expanded(
              child: BouncyTap(
                onTap: onNewSessionTap,
                child: Container(
                  height: 48.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: palette.accentPrimary,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  child: Text(
                    s.focusNewSessionAction,
                    style: AppTextStyles.font14Bold.copyWith(
                      color: palette.onAccent,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ),
            ),
            10.w.pw,
            Expanded(
              child: BouncyTap(
                onTap: onHistoryTap,
                child: Container(
                  height: 48.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: palette.elevatedSurface,
                    borderRadius: BorderRadius.circular(100.r),
                    border: Border.all(color: palette.elevatedBorder, width: 1.w),
                  ),
                  child: Text(
                    s.focusHistoryAction,
                    style: AppTextStyles.font14SemiBold.copyWith(
                      color: palette.bodyColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        10.h.ph,
        BouncyTap(
          onTap: onHomeTap,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Text(
              s.focusHomeAction,
              textAlign: TextAlign.center,
              style: AppTextStyles.font14Medium.copyWith(
                color: palette.mutedColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
