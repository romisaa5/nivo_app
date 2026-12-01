import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Reusable staggered spring entrance wrapper combining fade, vertical lift,
/// and subtle scale-in using [Curves.easeOutBack].
///
/// Respects [MediaQuery.disableAnimationsOf].
class StaggeredSpringEntrance extends StatelessWidget {
  const StaggeredSpringEntrance({
    super.key,
    required this.child,
    required this.index,
    this.stepDelayMs = 70,
    this.durationMs = 420,
    this.slideBegin = 0.12,
    this.scaleBegin = 0.96,
  });

  final Widget child;
  final int index;
  final int stepDelayMs;
  final int durationMs;
  final double slideBegin;
  final double scaleBegin;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return child;
    }

    final delay = (index * stepDelayMs).ms;
    final duration = durationMs.ms;

    return child
        .animate()
        .fadeIn(delay: delay, duration: duration, curve: Curves.easeOutCubic)
        .slideY(
          begin: slideBegin,
          end: 0,
          delay: delay,
          duration: duration,
          curve: Curves.easeOutBack,
        )
        .scale(
          begin: Offset(scaleBegin, scaleBegin),
          end: const Offset(1, 1),
          delay: delay,
          duration: duration,
          curve: Curves.easeOutBack,
        );
  }
}
