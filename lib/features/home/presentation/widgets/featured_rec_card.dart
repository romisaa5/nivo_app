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

/// Card presenting one featured recommendation with Why/Benefit/How details
/// and interactive feedback actions.
class FeaturedRecCard extends StatelessWidget {
  const FeaturedRecCard({
    super.key,
    required this.recommendation,
    required this.isSaved,
    required this.isHelpful,
    required this.onSave,
    required this.onHelpful,
    required this.onDismiss,
    required this.onMyAreas,
  });

  final RecommendationModel recommendation;
  final bool isSaved;
  final bool isHelpful;
  final VoidCallback onSave;
  final VoidCallback onHelpful;
  final VoidCallback onDismiss;
  final VoidCallback onMyAreas;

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
          Row(
            children: [
              Expanded(
                child: Text(
                  s.homeFeaturedRecHeader,
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              8.w.pw,
              NvioChip(label: s.homeDemoChip),
            ],
          ),
          10.h.ph,
          Divider(color: palette.dividerColor, height: 1.h),
          14.h.ph,
          AnimatedSwitcher(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 280),
            switchInCurve: Curves.easeOutCubic,
            child: Column(
              key: ValueKey<String>(recommendation.id),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      recommendation.title,
                      style: AppTextStyles.font16Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                    NvioChip(label: recommendation.typeLabel),
                    NvioChip(label: recommendation.lifeAreaLabel),
                  ],
                ),
                12.h.ph,
                _LabeledLine(
                  prefix: s.homeRecWhyPrefix,
                  text: recommendation.whyText,
                ),
                if (recommendation.evidenceText != null) ...[
                  6.h.ph,
                  _LabeledLine(
                    prefix: s.homeRecEvidencePrefix,
                    text: recommendation.evidenceText!,
                  ),
                ],
                6.h.ph,
                _LabeledLine(
                  prefix: s.homeRecBenefitPrefix,
                  text: recommendation.benefitText,
                ),
                6.h.ph,
                Wrap(
                  spacing: 8.w,
                  runSpacing: 6.h,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _LabeledLine(
                      prefix: s.homeRecHowPrefix,
                      text: recommendation.howText,
                    ),
                    NvioChip(
                      label: s.homeDurationMinutes(
                        recommendation.durationMinutes,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          16.h.ph,
          Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: [
              _PillActionButton(
                label: s.homeRecSaveLibrary,
                isActive: isSaved,
                onTap: onSave,
              ),
              _PillActionButton(
                label: s.homeRecHelpful,
                isActive: isHelpful,
                onTap: onHelpful,
              ),
              _PillActionButton(
                label: s.homeRecNotSuitable,
                isActive: false,
                onTap: onDismiss,
              ),
              _PillActionButton(
                label: s.homeRecMyAreas,
                isActive: false,
                onTap: onMyAreas,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LabeledLine extends StatelessWidget {
  const _LabeledLine({
    required this.prefix,
    required this.text,
  });

  final String prefix;
  final String text;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$prefix ',
            style: AppTextStyles.font13Regular.copyWith(
              fontWeight: FontWeight.w700,
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          TextSpan(
            text: text,
            style: AppTextStyles.font13Regular.copyWith(
              color: palette.bodyColor,
              height: 1.5,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.start,
    );
  }
}

class _PillActionButton extends StatelessWidget {
  const _PillActionButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 9.h),
        decoration: BoxDecoration(
          color: isActive ? palette.accentSoftFill : palette.elevatedSurface,
          borderRadius: BorderRadius.circular(100.r),
          border: Border.all(
            color: isActive ? palette.accentBorder : palette.elevatedBorder,
            width: 1.w,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.font13Regular.copyWith(
            fontWeight: FontWeight.w600,
            color: isActive ? palette.accentLight : palette.bodyColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ),
    );
  }
}
