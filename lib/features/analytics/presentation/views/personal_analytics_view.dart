import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/features/analytics/data/mock_analytics_data.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/features/analytics/presentation/cubit/analytics_cubit.dart';
import 'package:nivo/features/analytics/presentation/cubit/analytics_state.dart';
import 'package:nivo/features/analytics/presentation/widgets/analytics_app_bar.dart';
import 'package:nivo/features/analytics/presentation/widgets/analytics_duration_tab.dart';
import 'package:nivo/features/analytics/presentation/widgets/analytics_focus_tab.dart';
import 'package:nivo/features/analytics/presentation/widgets/analytics_locked_view.dart';
import 'package:nivo/features/analytics/presentation/widgets/analytics_methodology_sheet.dart';
import 'package:nivo/features/analytics/presentation/widgets/analytics_tab_switcher.dart';
import 'package:nivo/features/analytics/presentation/widgets/analytics_time_tab.dart';
import 'package:nivo/features/analytics/presentation/widgets/analytics_to_recs_card.dart';
import 'package:nivo/features/analytics/presentation/widgets/analytics_trend_tab.dart';
import 'package:nivo/features/analytics/presentation/widgets/data_volume_card.dart';
import 'package:nivo/features/analytics/presentation/widgets/top_insights_card.dart';

/// Standalone Personal Analytics ("تحليلاتي") screen supporting Locked vs
/// Unlocked preview, animated custom charts, and deep-dive insights.
class PersonalAnalyticsView extends StatelessWidget {
  const PersonalAnalyticsView({
    super.key,
    required this.onStartSession,
    required this.onSeeRecommendations,
  });

  final VoidCallback onStartSession;
  final VoidCallback onSeeRecommendations;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final disableAnim = MediaQuery.disableAnimationsOf(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BlocBuilder<AnalyticsCubit, AnalyticsState>(
      builder: (context, state) {
        final cubit = context.read<AnalyticsCubit>();

        final activeTabView = switch (state.activeTab) {
          AnalyticsTab.trend => const AnalyticsTrendTab(key: ValueKey('at_tr')),
          AnalyticsTab.time => const AnalyticsTimeTab(key: ValueKey('at_tm')),
          AnalyticsTab.dur =>
            const AnalyticsDurationTab(key: ValueKey('at_du')),
          AnalyticsTab.fac => const AnalyticsFocusTab(key: ValueKey('at_fa')),
        };

        return Scaffold(
          backgroundColor: palette.scaffoldBackground,
          appBar: AnalyticsAppBar(
            isUnlockedPreview: state.isUnlockedPreview,
            onTogglePreview: cubit.togglePreviewLock,
            onInfoTap: () => AnalyticsMethodologySheet.show(context),
          ),
          body: SafeArea(
            top: false,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 28.h),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: state.isUnlocked
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            DataVolumeCard(sessionCount: state.sessionCount),
                            14.h.ph,
                            TopInsightsCard(
                              insights: MockAnalyticsData.topInsights(),
                            ),
                            16.h.ph,
                            AnalyticsTabSwitcher(
                              activeTab: state.activeTab,
                              onTabSelected: cubit.selectTab,
                            ),
                            14.h.ph,
                            AnimatedSwitcher(
                              duration: disableAnim
                                  ? Duration.zero
                                  : const Duration(milliseconds: 280),
                              switchInCurve: Curves.easeOutCubic,
                              transitionBuilder: (child, anim) =>
                                  FadeTransition(
                                opacity: anim,
                                child: SlideTransition(
                                  position: Tween<Offset>(
                                    begin: Offset(isRtl ? -0.04 : 0.04, 0),
                                    end: Offset.zero,
                                  ).animate(anim),
                                  child: child,
                                ),
                              ),
                              child: activeTabView,
                            ),
                            14.h.ph,
                            AnalyticsToRecsCard(
                              patterns: MockAnalyticsData.detectedPatterns(),
                              onSeeRecommendations: onSeeRecommendations,
                            ),
                          ],
                        )
                      : AnalyticsLockedView(
                          currentSessions: state.sessionCount,
                          onStartSession: onStartSession,
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
