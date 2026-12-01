import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/generated/l10n.dart';

/// Card previewing personal focus pattern analytics (unlocked or locked
/// progress state).
class AnalyticsTeaserCard extends StatelessWidget {
  const AnalyticsTeaserCard({
    super.key,
    required this.completedSessions,
    required this.unlockTarget,
    required this.onActionTap,
    this.unlockedInsight,
  });

  final int completedSessions;
  final int unlockTarget;
  final VoidCallback onActionTap;
  final String? unlockedInsight;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final isUnlocked = completedSessions >= unlockTarget;
    final progress = (completedSessions / unlockTarget).clamp(0.0, 1.0);
    final remaining = (unlockTarget - completedSessions).clamp(0, unlockTarget);

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.homeAnalyticsTitle,
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              8.w.pw,
              NvioChip(
                label: s.homeNewChip,
                variant: NvioChipVariant.experimental,
              ),
            ],
          ),
          10.h.ph,
          if (isUnlocked && unlockedInsight != null) ...[
            Text(
              unlockedInsight!,
              style: AppTextStyles.font14Regular.copyWith(
                color: palette.bodyColor,
                height: 1.5,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            14.h.ph,
            BouncyTap(
              onTap: onActionTap,
              child: Container(
                height: 44.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: palette.accentPrimary,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Text(
                  s.homeAnalyticsViewFullButton,
                  style: AppTextStyles.font14Bold.copyWith(
                    color: palette.onAccent,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
            ),
          ] else ...[
            Text(
              s.homeAnalyticsLockedText(
                remaining,
                completedSessions,
                unlockTarget,
              ),
              style: AppTextStyles.font13Regular.copyWith(
                color: palette.mutedColor,
                height: 1.5,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            12.h.ph,
            ClipRRect(
              borderRadius: BorderRadius.circular(100.r),
              child: Container(
                height: 8.h,
                width: double.infinity,
                color: palette.elevatedSurface,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: progress),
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
                          gradient: LinearGradient(
                            colors: [
                              palette.accentPrimary,
                              palette.accentLight,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            14.h.ph,
            BouncyTap(
              onTap: onActionTap,
              child: Container(
                height: 44.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: palette.elevatedSurface,
                  borderRadius: BorderRadius.circular(100.r),
                  border: Border.all(color: palette.elevatedBorder, width: 1.w),
                ),
                child: Text(
                  s.homeAnalyticsViewDetailsButton,
                  style: AppTextStyles.font14SemiBold.copyWith(
                    color: palette.bodyColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
