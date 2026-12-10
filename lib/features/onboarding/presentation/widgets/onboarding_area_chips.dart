import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Multi-select wrap of NVIO's 7 life areas with tactile spring feedback.
class OnboardingAreaChips extends StatelessWidget {
  const OnboardingAreaChips({
    super.key,
    required this.selectedAreas,
    required this.onToggleArea,
  });

  final Set<LifeAreaId> selectedAreas;
  final ValueChanged<LifeAreaId> onToggleArea;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8.w,
      runSpacing: 10.h,
      children: LifeAreaId.values.map((area) {
        final isSelected = selectedAreas.contains(area);

        return BouncyTap(
          onTap: () => onToggleArea(area),
          child: AnimatedContainer(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 220),
            curve: Curves.easeOutBack,
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 13.w,
              vertical: 9.h,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? palette.accentSoftFill
                  : palette.elevatedSurface,
              borderRadius: BorderRadius.circular(100.r),
              border: Border.all(
                color: isSelected
                    ? palette.accentBorder
                    : palette.elevatedBorder,
                width: 1.w,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isSelected ? Icons.check_circle_rounded : area.icon,
                  size: 16.sp,
                  color: isSelected ? palette.accentLight : palette.mutedColor,
                ),
                6.w.pw,
                Text(
                  area.title(s),
                  style: AppTextStyles.font13Regular.copyWith(
                    fontWeight: FontWeight.w600,
                    color:
                        isSelected ? palette.titleColor : palette.bodyColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
