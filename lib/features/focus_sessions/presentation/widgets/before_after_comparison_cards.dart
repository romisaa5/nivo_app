import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/animated_progress_ring.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';
import 'package:nivo/generated/l10n.dart';

/// Side-by-side or stacked Before (Today's Estimate) and After (Actual Focus &
/// Goal Outcome) comparison cards.
class BeforeAfterComparisonCards extends StatelessWidget {
  const BeforeAfterComparisonCards({
    super.key,
    required this.record,
  });

  final FocusSessionRecord record;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final estimate = record.todayEstimateScore;
    final focusScorePct = ((record.focusRating ?? 0) * 20).clamp(0, 100);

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
                      s.focusBeforeCardTitle,
                      style: AppTextStyles.font16Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                  NvioChip(
                    label: s.homeExperimentalChip,
                    variant: NvioChipVariant.experimental,
                  ),
                ],
              ),
              12.h.ph,
              if (estimate == null)
                Text(
                  s.focusBeforeEmptyNote,
                  style: AppTextStyles.font13Regular.copyWith(
                    color: palette.mutedColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                )
              else
                Row(
                  children: [
                    AnimatedProgressRing(
                      score: estimate,
                      ringColor: estimate >= 70
                          ? palette.successColor
                          : (estimate >= 40
                              ? palette.warningColor
                              : palette.errorColor),
                      size: 68,
                      strokeWidth: 6,
                    ),
                    14.w.pw,
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: NvioChip(
                          label: estimate >= 70
                              ? s.homeProductivityHigh
                              : (estimate >= 40
                                  ? s.homeProductivityMedium
                                  : s.homeProductivityLow),
                          variant: estimate >= 70
                              ? NvioChipVariant.ok
                              : (estimate >= 40
                                  ? NvioChipVariant.warning
                                  : NvioChipVariant.error),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
        12.h.ph,
        NvioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                s.focusAfterCardTitle,
                style: AppTextStyles.font16Bold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
              12.h.ph,
              if (record.isAbandoned)
                Text(
                  s.focusAfterAbandonedNote,
                  style: AppTextStyles.font13Regular.copyWith(
                    color: palette.mutedColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                )
              else
                Row(
                  children: [
                    AnimatedProgressRing(
                      score: focusScorePct,
                      ringColor: palette.accentLight,
                      size: 68,
                      strokeWidth: 6,
                    ),
                    14.w.pw,
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: NvioChip(
                          label: record.statusLabel(s),
                          variant: record.statusVariant,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}
