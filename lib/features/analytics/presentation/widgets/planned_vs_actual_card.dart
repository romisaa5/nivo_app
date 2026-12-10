import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/generated/l10n.dart';

/// Animated horizontal comparison bars matching planned duration (25/45/60/90)
/// against actual average completion minutes.
class PlannedVsActualCard extends StatelessWidget {
  const PlannedVsActualCard({
    super.key,
    required this.rows,
  });

  final List<PlannedVsActualStat> rows;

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
          Text(
            s.analyticsPlannedVsActualTitle,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          for (int i = 0; i < rows.length; i++) ...[
            _AdherenceRow(
              item: rows[i],
              index: i,
              disableAnimations: disableAnimations,
            ),
            if (i < rows.length - 1) 12.h.ph,
          ],
        ],
      ),
    );
  }
}

class _AdherenceRow extends StatelessWidget {
  const _AdherenceRow({
    required this.item,
    required this.index,
    required this.disableAnimations,
  });

  final PlannedVsActualStat item;
  final int index;
  final bool disableAnimations;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final actualText = item.actualAverageMinutes ==
            item.actualAverageMinutes.roundToDouble()
        ? '${item.actualAverageMinutes.toInt()}'
        : item.actualAverageMinutes.toStringAsFixed(1);
    final ratio = item.adherenceRatio.clamp(0.0, 1.0);
    final pct = (ratio * 100).round();
    final barColor =
        ratio >= 0.85 ? palette.successColor : palette.warningColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${s.analyticsPlannedLabel(item.plannedMinutes)} · ${s.analyticsActualLabel(actualText)}',
                style: AppTextStyles.font12SemiBold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
            Text(
              '$pct%',
              style: AppTextStyles.font12Bold.copyWith(
                color: barColor,
              ),
            ),
          ],
        ),
        6.h.ph,
        Container(
          height: 8.h,
          decoration: BoxDecoration(
            color: palette.elevatedSurface,
            borderRadius: BorderRadius.circular(100.r),
          ),
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(
              begin: disableAnimations ? ratio : 0.0,
              end: ratio,
            ),
            duration: disableAnimations
                ? Duration.zero
                : Duration(milliseconds: 420 + (index * 70)),
            curve: Curves.easeOutCubic,
            builder: (context, val, _) => Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: val.clamp(0.05, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: barColor,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
