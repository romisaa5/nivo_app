import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/analytics/data/services/analytics_calculator.dart';
import 'package:nivo/features/analytics/presentation/widgets/focus_trend_line_chart_card.dart';
import 'package:nivo/features/analytics/presentation/widgets/recent_vs_earlier_card.dart';
import 'package:nivo/features/analytics/presentation/widgets/weekly_sessions_chart_card.dart';

/// Tab 1 ("الاتجاه"): Focus trend chart, recent comparison, and 8-week bars.
class AnalyticsTrendTab extends StatelessWidget {
  const AnalyticsTrendTab({
    super.key,
    required this.data,
  });

  final AnalyticsComputedData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StaggeredSpringEntrance(
          index: 0,
          child: FocusTrendLineChartCard(
            points: data.trendPoints,
            insights: data.trendInsights,
          ),
        ),
        14.h.ph,
        StaggeredSpringEntrance(
          index: 1,
          child: RecentVsEarlierCard(
            items: data.comparisons,
          ),
        ),
        14.h.ph,
        StaggeredSpringEntrance(
          index: 2,
          child: WeeklySessionsChartCard(
            bars: data.weeklyBars,
          ),
        ),
      ],
    );
  }
}
