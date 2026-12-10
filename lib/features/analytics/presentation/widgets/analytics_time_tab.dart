import 'package:flutter/material.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/analytics/data/services/analytics_calculator.dart';
import 'package:nivo/features/analytics/presentation/widgets/time_of_day_card.dart';

/// Tab 2 ("الوقت"): Time-of-day focus & goal rate breakdown.
class AnalyticsTimeTab extends StatelessWidget {
  const AnalyticsTimeTab({
    super.key,
    required this.data,
  });

  final AnalyticsComputedData data;

  @override
  Widget build(BuildContext context) {
    return StaggeredSpringEntrance(
      index: 0,
      child: TimeOfDayCard(
        periods: data.timePeriods,
        insights: data.timeInsights,
      ),
    );
  }
}
