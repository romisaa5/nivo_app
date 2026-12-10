import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/theme/nvio_palette.dart';

/// Ambient themed background canvas for the Onboarding flow using [NvioPalette].
class OnboardingBackground extends StatelessWidget {
  const OnboardingBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);

    return ColoredBox(
      color: palette.scaffoldBackground,
      child: Stack(
        fit: StackFit.expand,
        children: [
          PositionedDirectional(
            top: -120.h,
            start: -80.w,
            child: IgnorePointer(
              child: Container(
                width: 300.w,
                height: 300.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      palette.accentSoftFill,
                      palette.accentSoftFill.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          PositionedDirectional(
            bottom: -140.h,
            end: -90.w,
            child: IgnorePointer(
              child: Container(
                width: 320.w,
                height: 320.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      palette.mascotGlow,
                      palette.mascotGlow.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(child: child),
        ],
      ),
    );
  }
}
