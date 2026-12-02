import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/core/widgets/nvio_segmented_selector.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Daily capacity card with 1-4h selector, animated progress bar, live minute
/// count chip, priority area pills, and smooth over-capacity note.
class DailyCapacityCard extends StatelessWidget {
  const DailyCapacityCard({
    super.key,
    required this.availableHours,
    required this.usedMinutes,
    required this.capacityMinutes,
    required this.priorityAreas,
    required this.onHoursSelected,
    required this.onGoToGrowthTap,
  });

  final int availableHours;
  final int usedMinutes;
  final int capacityMinutes;
  final List<LifeAreaId> priorityAreas;
  final ValueChanged<int> onHoursSelected;
  final VoidCallback onGoToGrowthTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final isOver = usedMinutes > capacityMinutes;
    final fillRatio = capacityMinutes <= 0
        ? 0.0
        : (usedMinutes / capacityMinutes).clamp(0.0, 1.0);

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          NvioSegmentedSelector<int>(
            title: s.plannerCapacityTitle,
            options: const [1, 2, 3, 4],
            selectedValue: availableHours,
            labelBuilder: (h) => s.plannerHourUnit(h),
            onSelected: (h) {
              HapticFeedback.selectionClick();
              onHoursSelected(h);
            },
          ),
          16.h.ph,
          Row(
            children: [
              Expanded(
                child: Text(
                  s.plannerCapacityProgress(usedMinutes, capacityMinutes),
                  style: AppTextStyles.font14Bold.copyWith(
                    color: isOver ? palette.warningColor : palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              AnimatedSwitcher(
                duration: disableAnimations
                    ? Duration.zero
                    : const Duration(milliseconds: 240),
                switchInCurve: Curves.easeOutBack,
                transitionBuilder: (child, anim) => ScaleTransition(
                  scale: anim,
                  child: FadeTransition(opacity: anim, child: child),
                ),
                child: NvioChip(
                  key: ValueKey<bool>(isOver),
                  label: isOver
                      ? s.plannerCapacityOverChip
                      : s.plannerCapacityOkChip,
                  variant: isOver ? NvioChipVariant.warning : NvioChipVariant.ok,
                ),
              ),
            ],
          ),
          10.h.ph,
          Container(
            height: 9.h,
            decoration: BoxDecoration(
              color: palette.elevatedSurface,
              borderRadius: BorderRadius.circular(100.r),
            ),
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: fillRatio),
              duration: disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 380),
              curve: Curves.easeOutCubic,
              builder: (context, ratio, _) {
                return Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FractionallySizedBox(
                    widthFactor: ratio,
                    child: AnimatedContainer(
                      duration: disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 260),
                      decoration: BoxDecoration(
                        color: isOver
                            ? palette.warningColor
                            : palette.accentPrimary,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          12.h.ph,
          if (priorityAreas.isNotEmpty)
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: [
                for (final id in priorityAreas)
                  NvioChip(
                    label: id.title(s),
                    icon: Icons.star_rounded,
                    variant: NvioChipVariant.experimental,
                  ),
              ],
            )
          else
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: BouncyTap(
                onTap: onGoToGrowthTap,
                child: Text(
                  s.plannerNoPrioritiesLink,
                  style: AppTextStyles.font12SemiBold.copyWith(
                    color: palette.mutedColor,
                    decoration: TextDecoration.underline,
                    decorationColor: palette.mutedColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
            ),
          AnimatedSize(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            alignment: AlignmentDirectional.topCenter,
            child: isOver
                ? Padding(
                    padding: EdgeInsetsDirectional.only(top: 10.h),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 9.h,
                      ),
                      decoration: BoxDecoration(
                        color: palette.warningSoftFill,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: palette.warningColor.withValues(alpha: 0.45),
                          width: 1.w,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 16.sp,
                            color: palette.warningColor,
                          ),
                          8.w.pw,
                          Expanded(
                            child: Text(
                              s.plannerOverCapacityNote,
                              style: AppTextStyles.font12Regular.copyWith(
                                color: palette.titleColor,
                                height: 1.4,
                                letterSpacing: isRtl ? 0 : null,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
