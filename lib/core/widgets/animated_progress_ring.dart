import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';

/// Reusable circular progress ring animating smoothly from 0 to [score].
class AnimatedProgressRing extends StatelessWidget {
  const AnimatedProgressRing({
    super.key,
    required this.score,
    required this.ringColor,
    this.size = 94,
    this.strokeWidth = 8,
  });

  final int score;
  final Color ringColor;
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final clamped = score.clamp(0, 100);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: clamped.toDouble()),
      duration: disableAnimations
          ? Duration.zero
          : const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, animatedValue, _) {
        final progress = (animatedValue / 100).clamp(0.0, 1.0);

        return SizedBox(
          width: size.w,
          height: size.w,
          child: CustomPaint(
            painter: _RingPainter(
              progress: progress,
              activeColor: ringColor,
              trackColor: palette.elevatedBorder,
              strokeWidth: strokeWidth.w,
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${animatedValue.round()}',
                    style: AppTextStyles.font24Bold.copyWith(
                      color: palette.titleColor,
                      height: 1.0,
                    ),
                  ),
                  Text(
                    '/100',
                    style: AppTextStyles.font12Regular.copyWith(
                      fontSize: 10.5.sp,
                      color: palette.mutedColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.activeColor,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color activeColor;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final activePaint = Paint()
      ..color = activeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        activePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.trackColor != trackColor;
  }
}
