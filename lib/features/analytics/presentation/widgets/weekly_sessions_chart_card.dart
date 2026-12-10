import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/generated/l10n.dart';

/// 8-week animated vertical bar chart growing smoothly from bottom on appear.
class WeeklySessionsChartCard extends StatelessWidget {
  const WeeklySessionsChartCard({
    super.key,
    required this.bars,
  });

  final List<WeeklySessionBar> bars;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final maxCount = bars.fold<int>(1, (m, b) => math.max(m, b.count));

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.analyticsWeeklySessionsTitle,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          16.h.ph,
          SizedBox(
            height: 126.h,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (int i = 0; i < bars.length; i++)
                  Expanded(
                    child: _AnimatedWeekBar(
                      label: bars[i].label(isAr),
                      count: bars[i].count,
                      ratio: (bars[i].count / maxCount).clamp(0.08, 1.0),
                      isLast: i == bars.length - 1,
                      index: i,
                      disableAnimations: disableAnimations,
                      isRtl: isRtl,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedWeekBar extends StatelessWidget {
  const _AnimatedWeekBar({
    required this.label,
    required this.count,
    required this.ratio,
    required this.isLast,
    required this.index,
    required this.disableAnimations,
    required this.isRtl,
  });

  final String label;
  final int count;
  final double ratio;
  final bool isLast;
  final int index;
  final bool disableAnimations;
  final bool isRtl;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 3.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            '$count',
            style: AppTextStyles.font12SemiBold.copyWith(
              fontSize: 10.5.sp,
              color: isLast ? palette.accentLight : palette.mutedColor,
            ),
          ),
          4.h.ph,
          Expanded(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(
                  begin: disableAnimations ? ratio : 0.0,
                  end: ratio,
                ),
                duration: disableAnimations
                    ? Duration.zero
                    : Duration(milliseconds: 340 + (index * 50)),
                curve: Curves.easeOutCubic,
                builder: (context, val, _) => FractionallySizedBox(
                  heightFactor: val.clamp(0.06, 1.0),
                  widthFactor: 0.62,
                  child: Container(
                    decoration: BoxDecoration(
                      color: isLast
                          ? palette.accentPrimary
                          : palette.accentLight.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
              ),
            ),
          ),
          6.h.ph,
          Text(
            label,
            style: AppTextStyles.font12Regular.copyWith(
              fontSize: 10.5.sp,
              color: palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ),
    );
  }
}
