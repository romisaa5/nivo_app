import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/features/analytics/presentation/cubit/analytics_state.dart';

/// Cubit managing [PersonalAnalyticsView] tab state and real session-count
/// sync (plus optional debug preview toggle).
class AnalyticsCubit extends Cubit<AnalyticsState> {
  AnalyticsCubit() : super(const AnalyticsState());

  void selectTab(AnalyticsTab tab) {
    if (state.activeTab == tab) return;
    emit(state.copyWith(activeTab: tab));
  }

  void syncSessionCount(int count) {
    if (state.sessionCount == count) return;
    emit(state.copyWith(sessionCount: count));
  }

  void togglePreviewLock() {
    emit(state.copyWith(isUnlockedOverride: !state.isUnlockedOverride));
  }

  void resetDemo() {
    emit(const AnalyticsState());
  }
}
