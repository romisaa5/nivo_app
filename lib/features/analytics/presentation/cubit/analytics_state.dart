import 'package:nivo/features/analytics/data/mock_analytics_data.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';

/// Immutable UI state for [PersonalAnalyticsView].
class AnalyticsState {
  const AnalyticsState({
    this.activeTab = AnalyticsTab.trend,
    this.isUnlockedPreview = true,
  });

  final AnalyticsTab activeTab;
  final bool isUnlockedPreview;

  int get sessionCount => isUnlockedPreview
      ? MockAnalyticsData.unlockedSessions
      : MockAnalyticsData.lockedSessions;

  bool get isUnlocked => sessionCount >= MockAnalyticsData.unlockThreshold;

  AnalyticsState copyWith({
    AnalyticsTab? activeTab,
    bool? isUnlockedPreview,
  }) {
    return AnalyticsState(
      activeTab: activeTab ?? this.activeTab,
      isUnlockedPreview: isUnlockedPreview ?? this.isUnlockedPreview,
    );
  }
}
