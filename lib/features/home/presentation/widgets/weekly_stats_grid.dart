import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/home/presentation/widgets/stat_tile_card.dart';
import 'package:nivo/generated/l10n.dart';

/// 2x2 grid of weekly study summary [StatTileCard]s with staggered spring
/// entrances.
class WeeklyStatsGrid extends StatelessWidget {
  const WeeklyStatsGrid({
    super.key,
    required this.weeklySessionsCount,
    required this.weeklyStudyTotalMinutes,
    required this.goalsAchieved,
    required this.goalsTotal,
    required this.avgFocus,
  });

  final int weeklySessionsCount;
  final int weeklyStudyTotalMinutes;
  final int goalsAchieved;
  final int goalsTotal;
  final double avgFocus;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final hours = weeklyStudyTotalMinutes ~/ 60;
    final minutes = weeklyStudyTotalMinutes % 60;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: StaggeredSpringEntrance(
                index: 0,
                child: StatTileCard(
                  icon: Icons.calendar_today_rounded,
                  iconColor: palette.accentLight,
                  value: '$weeklySessionsCount',
                  label: s.homeWeeklySessionsLabel,
                ),
              ),
            ),
            12.w.pw,
            Expanded(
              child: StaggeredSpringEntrance(
                index: 1,
                child: StatTileCard(
                  icon: Icons.access_time_rounded,
                  iconColor: palette.infoColor,
                  value: s.homeHoursMinutes(hours, minutes),
                  label: s.homeStudyTimeLabel,
                ),
              ),
            ),
          ],
        ),
        12.h.ph,
        Row(
          children: [
            Expanded(
              child: StaggeredSpringEntrance(
                index: 2,
                child: StatTileCard(
                  icon: Icons.track_changes_rounded,
                  iconColor: palette.successColor,
                  value: s.homeGoalsRatio(goalsAchieved, goalsTotal),
                  label: s.homeGoalsAchievedLabel,
                ),
              ),
            ),
            12.w.pw,
            Expanded(
              child: StaggeredSpringEntrance(
                index: 3,
                child: StatTileCard(
                  icon: Icons.visibility_outlined,
                  iconColor: palette.warningColor,
                  value: s.homeFocusRatio(avgFocus.toStringAsFixed(1)),
                  label: s.homeAvgFocusLabel,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
