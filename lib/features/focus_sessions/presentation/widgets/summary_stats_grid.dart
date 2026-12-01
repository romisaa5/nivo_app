import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';
import 'package:nivo/features/home/presentation/widgets/stat_tile_card.dart';
import 'package:nivo/generated/l10n.dart';

/// 2x2 grid summarizing actual vs planned duration, breaks, distractions, and
/// recorded focus score.
class SummaryStatsGrid extends StatelessWidget {
  const SummaryStatsGrid({
    super.key,
    required this.record,
  });

  final FocusSessionRecord record;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final actualLabel = record.formatDuration(s, record.actualSeconds);
    final plannedLabel = record.formatDuration(s, record.plannedSeconds);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: StaggeredSpringEntrance(
                index: 0,
                child: StatTileCard(
                  icon: Icons.timer_outlined,
                  iconColor: palette.accentLight,
                  value: '$actualLabel / $plannedLabel',
                  label: s.focusSummaryDurationStat,
                ),
              ),
            ),
            12.w.pw,
            Expanded(
              child: StaggeredSpringEntrance(
                index: 1,
                child: StatTileCard(
                  icon: Icons.coffee_outlined,
                  iconColor: palette.infoColor,
                  value: record.breaksBucket?.label(s) ?? '—',
                  label: s.focusSummaryBreaksStat,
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
                  icon: Icons.notifications_off_outlined,
                  iconColor: palette.warningColor,
                  value: record.distractionsBucket?.label(s) ?? '—',
                  label: s.focusSummaryDistractionsStat,
                ),
              ),
            ),
            12.w.pw,
            Expanded(
              child: StaggeredSpringEntrance(
                index: 3,
                child: StatTileCard(
                  icon: Icons.visibility_outlined,
                  iconColor: palette.successColor,
                  value: record.focusRating != null
                      ? s.homeFocusRatio('${record.focusRating}')
                      : '—',
                  label: s.focusSummaryFocusStat,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
