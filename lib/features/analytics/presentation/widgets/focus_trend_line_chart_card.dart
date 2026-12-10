import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/features/analytics/presentation/widgets/insight_banner_tile.dart';
import 'package:nivo/generated/l10n.dart';

/// Custom-painted animated scatter plot (individual session focus) +
/// progressively drawn moving-average curve across 1-5 Y-axis.
class FocusTrendLineChartCard extends StatelessWidget {
  const FocusTrendLineChartCard({
    super.key,
    required this.points,
    required this.insights,
  });

  final List<SessionPoint> points;
  final List<AnalyticsInsight> insights;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.analyticsTrendChartTitle,
                  style: AppTextStyles.font16Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              8.w.pw,
              NvioChip(
                label: s.analyticsTrendImprovingChip,
                icon: Icons.trending_up_rounded,
                variant: NvioChipVariant.ok,
              ),
            ],
          ),
          14.h.ph,
          Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(
              height: 170.h,
              child: Row(
                children: [
                  SizedBox(
                    width: 20.w,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        for (int y = 5; y >= 1; y--)
                          Text(
                            '$y',
                            style: AppTextStyles.font12Regular.copyWith(
                              fontSize: 10.5.sp,
                              color: palette.mutedColor,
                            ),
                          ),
                      ],
                    ),
                  ),
                  6.w.pw,
                  Expanded(
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(
                        begin: disableAnimations ? 1.0 : 0.0,
                        end: 1.0,
                      ),
                      duration: disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 950),
                      curve: Curves.easeOutCubic,
                      builder: (context, progress, _) {
                        return CustomPaint(
                          size: Size.infinite,
                          painter: _FocusTrendPainter(
                            points: points,
                            progress: progress,
                            gridColor: palette.dividerColor,
                            dotColor: palette.infoColor,
                            lineColor: palette.accentLight,
                            fillColor: palette.accentSoftFill,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          12.h.ph,
          Row(
            children: [
              _LegendDot(color: palette.infoColor, label: s.analyticsLegendSession),
              16.w.pw,
              _LegendLine(color: palette.accentLight, label: s.analyticsLegendAvg),
            ],
          ),
          if (insights.isNotEmpty) ...[
            14.h.ph,
            for (int i = 0; i < insights.length; i++) ...[
              InsightBannerTile(insight: insights[i]),
              if (i < insights.length - 1) 8.h.ph,
            ],
          ],
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8.w,
          height: 8.w,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        6.w.pw,
        Text(
          label,
          style: AppTextStyles.font12Regular.copyWith(
            color: palette.mutedColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ],
    );
  }
}

class _LegendLine extends StatelessWidget {
  const _LegendLine({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14.w,
          height: 3.h,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(100.r),
          ),
        ),
        6.w.pw,
        Text(
          label,
          style: AppTextStyles.font12Regular.copyWith(
            color: palette.mutedColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ],
    );
  }
}

class _FocusTrendPainter extends CustomPainter {
  const _FocusTrendPainter({
    required this.points,
    required this.progress,
    required this.gridColor,
    required this.dotColor,
    required this.lineColor,
    required this.fillColor,
  });

  final List<SessionPoint> points;
  final double progress;
  final Color gridColor;
  final Color dotColor;
  final Color lineColor;
  final Color fillColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    const topPad = 8.0;
    const bottomPad = 8.0;
    const horizPad = 6.0;
    final usableHeight = size.height - topPad - bottomPad;
    final usableWidth = size.width - (horizPad * 2);

    double xFor(int i) =>
        horizPad + (i / (points.length - 1)) * usableWidth;
    double yFor(double focusValue) =>
        topPad + ((5.0 - focusValue.clamp(1.0, 5.0)) / 4.0) * usableHeight;

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;
    for (int level = 1; level <= 5; level++) {
      final y = yFor(level.toDouble());
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final avgPath = Path();
    for (int i = 0; i < points.length; i++) {
      final pt = Offset(xFor(i), yFor(points[i].movingAvg));
      if (i == 0) {
        avgPath.moveTo(pt.dx, pt.dy);
      } else {
        final prev = Offset(xFor(i - 1), yFor(points[i - 1].movingAvg));
        final midX = (prev.dx + pt.dx) / 2;
        avgPath.cubicTo(midX, prev.dy, midX, pt.dy, pt.dx, pt.dy);
      }
    }

    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    for (final PathMetric metric in avgPath.computeMetrics()) {
      final drawn = metric.extractPath(0, metric.length * progress);
      canvas.drawPath(drawn, linePaint);
    }

    final dotPaint = Paint()..color = dotColor;
    final haloPaint = Paint()..color = fillColor;
    for (int i = 0; i < points.length; i++) {
      final appearStart = (i / points.length) * 0.68;
      final rawScale = ((progress - appearStart) / 0.25).clamp(0.0, 1.0);
      if (rawScale <= 0) continue;
      final popScale = Curves.easeOutBack.transform(rawScale);
      final center = Offset(xFor(i), yFor(points[i].focus));
      canvas.drawCircle(center, 6.2 * popScale, haloPaint);
      canvas.drawCircle(center, 3.6 * popScale, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _FocusTrendPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.points != points ||
        oldDelegate.lineColor != lineColor;
  }
}
