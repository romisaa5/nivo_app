import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Selectable priority chips (up to 2) filtered to the areas the user picked.
class OnboardingPriorityChips extends StatelessWidget {
  const OnboardingPriorityChips({
    super.key,
    required this.availableAreas,
    required this.selectedPriorities,
    required this.onTogglePriority,
  });

  final List<LifeAreaId> availableAreas;
  final List<LifeAreaId> selectedPriorities;
  final ValueChanged<LifeAreaId> onTogglePriority;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Divider(color: palette.dividerColor, height: 1.h),
        14.h.ph,
        Text(
          s.onboardingPrioritiesLabel,
          textAlign: TextAlign.center,
          style: AppTextStyles.font14Bold.copyWith(
            color: palette.titleColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        10.h.ph,
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8.w,
          runSpacing: 8.h,
          children: availableAreas.map((area) {
            final isPriority = selectedPriorities.contains(area);

            return BouncyTap(
              onTap: () => onTogglePriority(area),
              child: AnimatedContainer(
                duration: disableAnimations
                    ? Duration.zero
                    : const Duration(milliseconds: 220),
                curve: Curves.easeOutBack,
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 13.w,
                  vertical: 8.h,
                ),
                decoration: BoxDecoration(
                  color: isPriority
                      ? palette.accentPrimary
                      : palette.elevatedSurface,
                  borderRadius: BorderRadius.circular(100.r),
                  border: Border.all(
                    color: isPriority
                        ? palette.accentPrimary
                        : palette.elevatedBorder,
                    width: 1.w,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isPriority
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      size: 16.sp,
                      color: isPriority
                          ? palette.onAccent
                          : palette.mutedColor,
                    ),
                    5.w.pw,
                    Text(
                      area.title(s),
                      style: AppTextStyles.font13Regular.copyWith(
                        fontWeight: FontWeight.w600,
                        color:
                            isPriority ? palette.onAccent : palette.bodyColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
