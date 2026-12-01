import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/animated_progress_ring.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/active_timer_ring.dart';
import 'package:nivo/generated/l10n.dart';

/// Hero completion card showing the Hero progress ring, dynamic title,
/// actual vs planned duration, and animated linear progress bar.
class CompletedSessionHeroCard extends StatelessWidget {
  const CompletedSessionHeroCard({
    super.key,
    required this.completionPercent,
    required this.actualLabel,
    required this.plannedLabel,
    required this.taskTitle,
    required this.taskTypeLabel,
  });

  final int completionPercent;
  final String actualLabel;
  final String plannedLabel;
  final String taskTitle;
  final String taskTypeLabel;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final isFull = completionPercent >= 100;
    final ringColor =
        isFull ? palette.successColor : palette.accentLight;

    return NvioCard(
      style: NvioCardStyle.heroGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Hero(
                tag: focusHeroRingTag,
                child: Material(
                  type: MaterialType.transparency,
                  child: AnimatedProgressRing(
                    score: completionPercent,
                    ringColor: ringColor,
                    size: 92,
                  ),
                ),
              ),
              16.w.pw,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NvioChip(label: taskTypeLabel, variant: NvioChipVariant.ok),
                    8.h.ph,
                    Text(
                      isFull
                          ? s.focusCompletedFullTitle
                          : s.focusCompletedEarlyTitle,
                      style: AppTextStyles.font18Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                    4.h.ph,
                    Text(
                      s.focusActualVsPlanned(actualLabel, plannedLabel),
                      style: AppTextStyles.font13Regular.copyWith(
                        color: palette.mutedColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          14.h.ph,
          Text(
            taskTitle,
            style: AppTextStyles.font14SemiBold.copyWith(
              color: palette.bodyColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          10.h.ph,
          ClipRRect(
            borderRadius: BorderRadius.circular(100.r),
            child: Container(
              height: 8.h,
              width: double.infinity,
              color: palette.elevatedSurface,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(
                  begin: 0,
                  end: (completionPercent / 100).clamp(0.0, 1.0),
                ),
                duration: disableAnimations
                    ? Duration.zero
                    : const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) {
                  return FractionallySizedBox(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: value,
                    child: Container(
                      decoration: BoxDecoration(
                        color: ringColor,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
