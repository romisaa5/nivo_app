import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Airy life-area card showing title, optional priority badge, calm
/// description, micro-step pill, animated 7-day counter, "I Did It" button,
/// and filtered Library button.
class LifeAreaCard extends StatelessWidget {
  const LifeAreaCard({
    super.key,
    required this.areaId,
    required this.isPriority,
    required this.sevenDayCount,
    required this.libraryCount,
    required this.onDidItTap,
    required this.onOpenLibraryTap,
  });

  final LifeAreaId areaId;
  final bool isPriority;
  final int sevenDayCount;
  final int libraryCount;
  final VoidCallback onDidItTap;
  final VoidCallback onOpenLibraryTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return NvioCard(
      style: isPriority ? NvioCardStyle.heroGradient : NvioCardStyle.standard,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 36.w,
                height: 36.w,
                decoration: BoxDecoration(
                  color: palette.accentSoftFill,
                  borderRadius: BorderRadius.circular(11.r),
                ),
                child: Icon(
                  areaId.icon,
                  size: 19.sp,
                  color: palette.accentLight,
                ),
              ),
              10.w.pw,
              Expanded(
                child: Text(
                  areaId.title(s),
                  style: AppTextStyles.font16Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              if (isPriority) ...[
                8.w.pw,
                NvioChip(
                  label: s.growthPriorityChip,
                  icon: Icons.star_rounded,
                  variant: NvioChipVariant.experimental,
                ),
              ],
            ],
          ),
          10.h.ph,
          Text(
            areaId.description(s),
            style: AppTextStyles.font13Regular.copyWith(
              color: palette.bodyColor,
              height: 1.5,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          12.h.ph,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 9.h),
            decoration: BoxDecoration(
              color: palette.elevatedSurface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: palette.elevatedBorder, width: 1.w),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.bolt_rounded,
                  size: 16.sp,
                  color: palette.accentLight,
                ),
                6.w.pw,
                Expanded(
                  child: Text(
                    s.growthMicroStepBadge(
                      areaId.microStep(s),
                      areaId.microStepMinutes,
                    ),
                    style: AppTextStyles.font12SemiBold.copyWith(
                      color: palette.titleColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
          10.h.ph,
          AnimatedSwitcher(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 280),
            switchInCurve: Curves.easeOutBack,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.35),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            child: Align(
              key: ValueKey<int>(sevenDayCount),
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                s.growthSevenDayProgress(sevenDayCount),
                style: AppTextStyles.font12Regular.copyWith(
                  color: palette.mutedColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ),
          14.h.ph,
          Row(
            children: [
              Expanded(
                child: BouncyTap(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    onDidItTap();
                  },
                  child: Container(
                    height: 42.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: palette.accentPrimary,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_rounded,
                          size: 17.sp,
                          color: palette.onAccent,
                        ),
                        6.w.pw,
                        Text(
                          s.growthIDidItButton,
                          style: AppTextStyles.font14Bold.copyWith(
                            color: palette.onAccent,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              10.w.pw,
              BouncyTap(
                onTap: onOpenLibraryTap,
                child: Container(
                  height: 42.h,
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: palette.elevatedSurface,
                    borderRadius: BorderRadius.circular(100.r),
                    border:
                        Border.all(color: palette.elevatedBorder, width: 1.w),
                  ),
                  child: Text(
                    s.growthLibraryButton(libraryCount),
                    style: AppTextStyles.font13Regular.copyWith(
                      fontWeight: FontWeight.w600,
                      color: palette.bodyColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
