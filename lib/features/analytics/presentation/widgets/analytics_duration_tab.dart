import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/analytics/data/services/analytics_calculator.dart';
import 'package:nivo/features/analytics/presentation/widgets/duration_buckets_chart_card.dart';
import 'package:nivo/features/analytics/presentation/widgets/planned_vs_actual_card.dart';

/// Tab 3 ("المدة"): Planned vs Actual bars and Duration buckets chart.
class AnalyticsDurationTab extends StatelessWidget {
  const AnalyticsDurationTab({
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
          child: PlannedVsActualCard(
            rows: data.plannedVsActual,
          ),
        ),
        14.h.ph,
        StaggeredSpringEntrance(
          index: 1,
          child: DurationBucketsChartCard(
            buckets: data.durationBuckets,
            insights: data.durationInsights,
          ),
        ),
      ],
    );
  }
}
