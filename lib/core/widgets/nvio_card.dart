import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/theme/nvio_palette.dart';

enum NvioCardStyle { standard, heroGradient, dashed }

/// Reusable rounded NVIO card supporting standard, hero-gradient, and dashed
/// surface treatments.
class NvioCard extends StatelessWidget {
  const NvioCard({
    super.key,
    required this.child,
    this.style = NvioCardStyle.standard,
    this.padding,
    this.borderRadius,
    this.borderColor,
  });

  final Widget child;
  final NvioCardStyle style;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final radius = borderRadius ?? 20.r;
    final resolvedPadding = padding ?? EdgeInsets.all(18.w);

    final decoration = BoxDecoration(
      color: style == NvioCardStyle.heroGradient ? null : palette.cardBackground,
      gradient: style == NvioCardStyle.heroGradient
          ? LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [palette.heroCardStart, palette.heroCardEnd],
            )
          : null,
      borderRadius: BorderRadius.circular(radius),
      border: style == NvioCardStyle.dashed
          ? null
          : Border.all(
              color: borderColor ?? palette.cardBorder,
              width: 1.w,
            ),
    );

    final cardBody = Container(
      width: double.infinity,
      padding: resolvedPadding,
      decoration: decoration,
      child: child,
    );

    if (style != NvioCardStyle.dashed) {
      return cardBody;
    }

    return CustomPaint(
      painter: _DashedRoundedRectPainter(
        color: borderColor ?? palette.cardBorder,
        radius: radius,
        strokeWidth: 1.2.w,
      ),
      child: cardBody,
    );
  }
}

class _DashedRoundedRectPainter extends CustomPainter {
  const _DashedRoundedRectPainter({
    required this.color,
    required this.radius,
    required this.strokeWidth,
  });

  final Color color;
  final double radius;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);

    const dashWidth = 6.0;
    const dashSpace = 4.0;
    for (final PathMetric metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = (distance + dashWidth).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRoundedRectPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.radius != radius ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
