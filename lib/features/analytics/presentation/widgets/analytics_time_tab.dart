import 'package:flutter/material.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/analytics/data/mock_analytics_data.dart';
import 'package:nivo/features/analytics/presentation/widgets/time_of_day_card.dart';

/// Tab 2 ("الوقت"): Time-of-day focus & goal rate breakdown.
class AnalyticsTimeTab extends StatelessWidget {
  const AnalyticsTimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return StaggeredSpringEntrance(
      index: 0,
      child: TimeOfDayCard(
        periods: MockAnalyticsData.timePeriods(),
        insights: MockAnalyticsData.timeInsights(),
      ),
    );
  }
}
