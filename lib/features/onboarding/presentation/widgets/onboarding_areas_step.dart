import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:nivo/features/onboarding/presentation/widgets/onboarding_area_chips.dart';
import 'package:nivo/features/onboarding/presentation/widgets/onboarding_priority_chips.dart';
import 'package:nivo/generated/l10n.dart';

/// Step 2: Optional multi-select life areas, smooth animated priorities reveal
/// (up to 2), registration CTA, and calm cloud-save footer note.
class OnboardingAreasStep extends StatelessWidget {
  const OnboardingAreasStep({
    super.key,
    required this.state,
    required this.onToggleArea,
    required this.onTogglePriority,
    required this.onFinish,
  });

  final OnboardingState state;
  final ValueChanged<LifeAreaId> onToggleArea;
  final bool Function(LifeAreaId area) onTogglePriority;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final hasSelectedAreas = state.selectedAreas.isNotEmpty;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          s.onboardingAreasTitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.font20Bold.copyWith(
            color: palette.titleColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        8.h.ph,
        Text(
          s.onboardingAreasSubtitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.font13Regular.copyWith(
            color: palette.mutedColor,
            height: 1.55,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        18.h.ph,
        OnboardingAreaChips(
          selectedAreas: state.selectedAreas,
          onToggleArea: onToggleArea,
        ),
        AnimatedSize(
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          alignment: AlignmentDirectional.topCenter,
          child: hasSelectedAreas
              ? Padding(
                  padding: EdgeInsetsDirectional.only(top: 16.h),
                  child: disableAnimations
                      ? OnboardingPriorityChips(
                          availableAreas: state.orderedSelectedAreas,
                          selectedPriorities: state.selectedPriorities,
                          onTogglePriority: (area) {
                            if (!onTogglePriority(area)) {
                              AppSnackBar.showInfo(
                                context,
                                s.onboardingPrioritiesMaxLimit,
                              );
                            }
                          },
                        )
                      : OnboardingPriorityChips(
                          availableAreas: state.orderedSelectedAreas,
                          selectedPriorities: state.selectedPriorities,
                          onTogglePriority: (area) {
                            if (!onTogglePriority(area)) {
                              AppSnackBar.showInfo(
                                context,
                                s.onboardingPrioritiesMaxLimit,
                              );
                            }
                          },
                        ).animate().fadeIn(
                            duration: 240.ms,
                            curve: Curves.easeOutCubic,
                          ),
                )
              : const SizedBox.shrink(),
        ),
        24.h.ph,
        Center(
          child: BouncyTap(
            onTap: onFinish,
            child: Container(
              constraints: BoxConstraints(minWidth: 230.w),
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 26.w,
                vertical: 14.h,
              ),
              decoration: BoxDecoration(
                color: palette.accentPrimary,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Text(
                s.onboardingAreasFinishButton,
                textAlign: TextAlign.center,
                style: AppTextStyles.font14Bold.copyWith(
                  color: palette.onAccent,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ),
        ),
        12.h.ph,
        Text(
          s.onboardingAreasFooterNote,
          textAlign: TextAlign.center,
          style: AppTextStyles.font12Regular.copyWith(
            color: palette.mutedColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ],
    );
  }
}
