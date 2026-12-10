import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/analytics/data/services/analytics_calculator.dart';
import 'package:nivo/features/analytics/presentation/widgets/correlation_factors_card.dart';
import 'package:nivo/features/analytics/presentation/widgets/session_conditions_comparison_card.dart';

/// Tab 4 ("التركيز"): Correlation factor bars and condition comparisons.
class AnalyticsFocusTab extends StatelessWidget {
  const AnalyticsFocusTab({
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
          child: CorrelationFactorsCard(
            factors: data.correlationFactors,
          ),
        ),
        14.h.ph,
        StaggeredSpringEntrance(
          index: 1,
          child: SessionConditionsComparisonCard(
            comparisons: data.conditionComparisons,
            insights: data.focusInsights,
          ),
        ),
      ],
    );
  }
}
