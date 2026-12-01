import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/generated/l10n.dart';

/// Shared Hero tag for smooth ring transitions across Active -> Post -> Summary.
const String focusHeroRingTag = 'focus_progress_hero_ring';

/// Large circular countdown ring (`280px` max) with continuous breathing glow,
/// smooth sweeping arc, `MM:SS` countdown clock, and Hero transition support.
class ActiveTimerRing extends StatefulWidget {
  const ActiveTimerRing({
    super.key,
    required this.plannedSeconds,
    required this.remainingSeconds,
    required this.isRunning,
  });

  final int plannedSeconds;
  final int remainingSeconds;
  final bool isRunning;

  @override
  State<ActiveTimerRing> createState() => _ActiveTimerRingState();
}

class _ActiveTimerRingState extends State<ActiveTimerRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncPulse();
  }

  @override
  void didUpdateWidget(covariant ActiveTimerRing oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRunning != oldWidget.isRunning) {
      _syncPulse();
    }
  }

  void _syncPulse() {
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    if (disableAnimations || !widget.isRunning) {
      _pulseController.stop();
      _pulseController.value = 0;
    } else if (!_pulseController.isAnimating) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  String _formatClock(int totalSeconds) {
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final diameter = math.min(256.w, 280.0);
    final progress = widget.plannedSeconds > 0
        ? (widget.remainingSeconds / widget.plannedSeconds).clamp(0.0, 1.0)
        : 0.0;

    return Hero(
      tag: focusHeroRingTag,
      child: Material(
        type: MaterialType.transparency,
        child: AnimatedBuilder(
          animation: _pulseController,
          builder: (context, child) {
            final glowAlpha = disableAnimations
                ? 0.20
                : 0.16 + (_pulseController.value * 0.16);
            final glowSpread = disableAnimations
                ? 4.0
                : 2.0 + (_pulseController.value * 10.0);

            return Container(
              width: diameter,
              height: diameter,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: palette.accentLight.withValues(alpha: glowAlpha),
                    blurRadius: 28.r,
                    spreadRadius: glowSpread,
                  ),
                ],
              ),
              child: child,
            );
          },
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 1.0, end: progress),
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            builder: (context, animatedProgress, _) {
              return CustomPaint(
                painter: _TimerArcPainter(
                  progress: animatedProgress,
                  activeColor: palette.accentLight,
                  trackColor: palette.elevatedBorder,
                  fillColor: palette.cardBackground,
                  strokeWidth: 11.w,
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatClock(widget.remainingSeconds),
                        style: AppTextStyles.font48Bold.copyWith(
                          fontSize: 42.sp,
                          color: palette.titleColor,
                          height: 1.05,
                        ),
                      ),
                      6.h.ph,
                      Text(
                        s.focusRemainingLabel,
                        style: AppTextStyles.font13Regular.copyWith(
                          color: palette.mutedColor,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TimerArcPainter extends CustomPainter {
  const _TimerArcPainter({
    required this.progress,
    required this.activeColor,
    required this.trackColor,
    required this.fillColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color activeColor;
  final Color trackColor;
  final Color fillColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    canvas.drawCircle(center, radius, Paint()..color = fillColor);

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
  bool shouldRepaint(covariant _TimerArcPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.trackColor != trackColor;
  }
}
