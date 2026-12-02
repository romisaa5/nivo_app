import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/features/analytics/presentation/cubit/analytics_state.dart';

/// Interactive local cubit for [PersonalAnalyticsView] tab switching and
/// Locked (<20 sessions) vs Unlocked (>=20 sessions) demo state preview.
class AnalyticsCubit extends Cubit<AnalyticsState> {
  AnalyticsCubit() : super(const AnalyticsState());

  void selectTab(AnalyticsTab tab) {
    if (state.activeTab == tab) return;
    emit(state.copyWith(activeTab: tab));
  }

  void togglePreviewLock() {
    emit(state.copyWith(isUnlockedPreview: !state.isUnlockedPreview));
  }

  void resetDemo() {
    emit(const AnalyticsState());
  }
}
