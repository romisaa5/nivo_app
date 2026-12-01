import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/home/data/models/weekly_study_day_model.dart';
import 'package:nivo/generated/l10n.dart';

/// 7-day animated vertical bar chart growing upward with staggered
/// [Curves.easeOutBack] spring bounce.
class WeeklyStudyChartCard extends StatelessWidget {
  const WeeklyStudyChartCard({super.key, required this.days});

  final List<WeeklyStudyDayModel> days;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final maxMinutes = days.fold<int>(
      1,
      (prev, element) => math.max(prev, element.minutes),
    );

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.homeWeeklyChartTitle,
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              Text(
                s.homeWeeklyChartSubtitle,
                style: AppTextStyles.font12Regular.copyWith(
                  color: palette.mutedColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ],
          ),
          18.h.ph,
          SizedBox(
            height: 164.h,
            child: Stack(
              children: [
                Positioned.fill(
                  bottom: 24.h,
                  top: 22.h,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      3,
                      (_) => Divider(
                        color: palette.dividerColor.withValues(alpha: 0.65),
                        height: 1,
                      ),
                    ),
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (int i = 0; i < days.length; i++) ...[
                      Expanded(
                        child: _AnimatedChartBar(
                          day: days[i],
                          maxMinutes: maxMinutes,
                          index: i,
                          disableAnimations: disableAnimations,
                        ),
                      ),
                      if (i < days.length - 1) 6.w.pw,
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedChartBar extends StatelessWidget {
  const _AnimatedChartBar({
    required this.day,
    required this.maxMinutes,
    required this.index,
    required this.disableAnimations,
  });

  final WeeklyStudyDayModel day;
  final int maxMinutes;
  final int index;
  final bool disableAnimations;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final ratio = (day.minutes / maxMinutes).clamp(0.08, 1.0);
    final baseMaxHeight = 96.h;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          '${day.minutes}',
          style: AppTextStyles.font12Regular.copyWith(
            fontSize: 10.5.sp,
            color: day.isToday ? palette.accentLight : palette.mutedColor,
            fontWeight: day.isToday ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
        6.h.ph,
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: ratio),
          duration: disableAnimations
              ? Duration.zero
              : Duration(milliseconds: 560 + (index * 70)),
          curve: Curves.easeOutBack,
          builder: (context, animatedRatio, _) {
            final barHeight = (baseMaxHeight * animatedRatio).clamp(
              4.0,
              baseMaxHeight * 1.12,
            );

            return Container(
              width: 18.w,
              height: barHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(8.r),
                  bottom: Radius.circular(4.r),
                ),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: day.isToday
                      ? [palette.accentPrimary, palette.accentLight]
                      : [
                          palette.accentPrimary.withValues(alpha: 0.55),
                          palette.accentLight.withValues(alpha: 0.72),
                        ],
                ),
                boxShadow: day.isToday
                    ? [
                        BoxShadow(
                          color: palette.accentLight.withValues(alpha: 0.35),
                          blurRadius: 10.r,
                          offset: Offset(0, 2.h),
                        ),
                      ]
                    : null,
              ),
            );
          },
        ),
        8.h.ph,
        Text(
          day.dayLabel,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.font12Regular.copyWith(
            fontSize: 11.sp,
            color: day.isToday ? palette.titleColor : palette.mutedColor,
            fontWeight: day.isToday ? FontWeight.w700 : FontWeight.w400,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ],
    );
  }
}
