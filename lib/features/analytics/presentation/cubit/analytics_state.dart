import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/features/analytics/data/services/analytics_calculator.dart';

/// Immutable UI state for [PersonalAnalyticsView].
class AnalyticsState {
  const AnalyticsState({
    this.activeTab = AnalyticsTab.trend,
    this.sessionCount = 0,
    this.isUnlockedOverride = false,
  });

  final AnalyticsTab activeTab;
  final int sessionCount;
  final bool isUnlockedOverride;

  bool get isUnlocked =>
      sessionCount >= AnalyticsCalculator.unlockThreshold ||
      isUnlockedOverride;

  AnalyticsState copyWith({
    AnalyticsTab? activeTab,
    int? sessionCount,
    bool? isUnlockedOverride,
  }) {
    return AnalyticsState(
      activeTab: activeTab ?? this.activeTab,
      sessionCount: sessionCount ?? this.sessionCount,
      isUnlockedOverride: isUnlockedOverride ?? this.isUnlockedOverride,
    );
  }
}
