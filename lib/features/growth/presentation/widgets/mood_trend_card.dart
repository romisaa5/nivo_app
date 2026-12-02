import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/growth/data/models/mood_day_entry.dart';
import 'package:nivo/generated/l10n.dart';

/// Animated 7-day vertical mood bar chart with factual, non-judgmental pattern
/// summary when at least 3 days are logged.
class MoodTrendCard extends StatelessWidget {
  const MoodTrendCard({
    super.key,
    required this.entries,
  });

  final List<MoodDayEntry> entries;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final locale = Localizations.localeOf(context).languageCode;

    final loggedEntries = entries.where((e) => e.isLogged).toList();
    final stressDays =
        loggedEntries.where((e) => (e.stress ?? 0) >= 4).length;
    final lowEnergyDays =
        loggedEntries.where((e) => (e.energy ?? 5) <= 2).length;
    final highLoadDays =
        loggedEntries.where((e) => (e.mentalLoad ?? 0) >= 4).length;

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.growthMoodChartTitle,
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              8.w.pw,
              NvioChip(
                label: s.growthMoodFromLogsChip,
                variant: NvioChipVariant.experimental,
              ),
            ],
          ),
          18.h.ph,
          SizedBox(
            height: 132.h,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (int i = 0; i < entries.length; i++)
                  Expanded(
                    child: _MoodDayBar(
                      entry: entries[i],
                      dayLabel: DateFormat('E', locale).format(entries[i].date),
                      index: i,
                      disableAnimations: disableAnimations,
                      isRtl: isRtl,
                    ),
                  ),
              ],
            ),
          ),
          16.h.ph,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: palette.elevatedSurface,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: palette.elevatedBorder, width: 1.w),
            ),
            child: Text(
              loggedEntries.length >= 3
                  ? s.growthMoodSummary(stressDays, lowEnergyDays, highLoadDays)
                  : s.growthMoodNotEnoughLogs,
              style: AppTextStyles.font12Regular.copyWith(
                color: palette.bodyColor,
                height: 1.5,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MoodDayBar extends StatelessWidget {
  const _MoodDayBar({
    required this.entry,
    required this.dayLabel,
    required this.index,
    required this.disableAnimations,
    required this.isRtl,
  });

  final MoodDayEntry entry;
  final String dayLabel;
  final int index;
  final bool disableAnimations;
  final bool isRtl;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final mood = entry.mood;
    final targetRatio = mood == null ? 0.08 : (mood.clamp(1, 5) / 5.0);
    final barColor = mood == null
        ? palette.elevatedBorder
        : (mood >= 4
            ? palette.successColor
            : (mood == 3 ? palette.accentLight : palette.warningColor));

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (mood != null) ...[
            Text(
              '$mood',
              style: AppTextStyles.font12SemiBold.copyWith(
                fontSize: 11.sp,
                color: palette.mutedColor,
              ),
            ),
            4.h.ph,
          ],
          Expanded(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(
                  begin: disableAnimations ? targetRatio : 0.0,
                  end: targetRatio,
                ),
                duration: disableAnimations
                    ? Duration.zero
                    : Duration(milliseconds: 360 + (index * 45)),
                curve: Curves.easeOutCubic,
                builder: (context, ratio, _) {
                  return FractionallySizedBox(
                    heightFactor: ratio.clamp(0.06, 1.0),
                    widthFactor: 0.62,
                    child: Container(
                      decoration: BoxDecoration(
                        color: barColor,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          8.h.ph,
          Text(
            dayLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.font12Regular.copyWith(
              fontSize: 11.sp,
              color: palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ),
    );
  }
}
