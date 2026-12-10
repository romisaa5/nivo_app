import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_state.dart';
import 'package:nivo/generated/l10n.dart';

/// Header for Growth ("رحلتي") with title, calm subtitle, "Edit Areas" pill,
/// and sliding 2-tab pill switcher (`مجالاتي` | `حالتي وتأملاتي`).
class GrowthHeader extends StatelessWidget {
  const GrowthHeader({
    super.key,
    required this.activeTab,
    required this.onTabSelected,
    required this.onEditAreasTap,
  });

  final GrowthTab activeTab;
  final ValueChanged<GrowthTab> onTabSelected;
  final VoidCallback onEditAreasTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final activeIndex = activeTab == GrowthTab.myAreas ? 0 : 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                s.growthTitle,
                style: AppTextStyles.font24Bold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
            8.w.pw,
            BouncyTap(
              onTap: onEditAreasTap,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: palette.accentSoftFill,
                  borderRadius: BorderRadius.circular(100.r),
                  border: Border.all(
                    color: palette.accentBorder.withValues(alpha: 0.6),
                    width: 1.w,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.tune_rounded,
                      size: 16.sp,
                      color: palette.accentLight,
                    ),
                    6.w.pw,
                    Text(
                      s.growthEditAreasButton,
                      style: AppTextStyles.font12Bold.copyWith(
                        color: palette.accentLight,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        6.h.ph,
        Text(
          s.growthSubtitle,
          style: AppTextStyles.font13Regular.copyWith(
            color: palette.mutedColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        16.h.ph,
        Container(
          height: 44.h,
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: palette.cardBackground,
            borderRadius: BorderRadius.circular(100.r),
            border: Border.all(color: palette.cardBorder, width: 1.w),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final slotWidth = constraints.maxWidth / 2;

              return Stack(
                children: [
                  AnimatedPositionedDirectional(
                    duration: disableAnimations
                        ? Duration.zero
                        : const Duration(milliseconds: 340),
                    curve: Curves.easeOutBack,
                    start: activeIndex * slotWidth,
                    top: 0,
                    bottom: 0,
                    width: slotWidth,
                    child: Container(
                      decoration: BoxDecoration(
                        color: palette.accentPrimary,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      _TabLabel(
                        label: s.growthTabMyAreas,
                        isSelected: activeIndex == 0,
                        isRtl: isRtl,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onTabSelected(GrowthTab.myAreas);
                        },
                      ),
                      _TabLabel(
                        label: s.growthTabMoodReflections,
                        isSelected: activeIndex == 1,
                        isRtl: isRtl,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onTabSelected(GrowthTab.moodReflections);
                        },
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TabLabel extends StatelessWidget {
  const _TabLabel({
    required this.label,
    required this.isSelected,
    required this.isRtl,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final bool isRtl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.font13Regular.copyWith(
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
              color: isSelected ? palette.onAccent : palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
      ),
    );
  }
}
