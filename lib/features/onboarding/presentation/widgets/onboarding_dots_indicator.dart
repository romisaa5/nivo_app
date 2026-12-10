import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';

/// Morphing 3-dot progress indicator pinned at the bottom of the Onboarding
/// card; active step elongates smoothly from `8px` to `22px`.
class OnboardingDotsIndicator extends StatelessWidget {
  const OnboardingDotsIndicator({
    super.key,
    required this.totalSteps,
    required this.currentStep,
    this.onDotTap,
  });

  final int totalSteps;
  final int currentStep;
  final ValueChanged<int>? onDotTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalSteps, (index) {
        final isActive = index == currentStep;
        return BouncyTap(
          onTap: onDotTap != null ? () => onDotTap!(index) : null,
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 4.w,
              vertical: 4.h,
            ),
            child: AnimatedContainer(
              duration: disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 280),
              curve: Curves.easeOutBack,
              width: isActive ? 22.w : 8.w,
              height: 8.h,
              decoration: BoxDecoration(
                color: isActive
                    ? palette.accentLight
                    : palette.elevatedBorder,
                borderRadius: BorderRadius.circular(100.r),
              ),
            ),
          ),
        );
      }),
    );
  }
}
