import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/authentication/manager/cubit/auth_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/navigation/focus_route_transitions.dart';
import 'package:nivo/features/focus_sessions/presentation/views/session_history_view.dart';
import 'package:nivo/features/focus_sessions/presentation/views/session_setup_view.dart';
import 'package:nivo/features/focus_sessions/presentation/views/session_summary_view.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_cubit.dart';
import 'package:nivo/features/home/data/models/home_dashboard_metrics.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_cubit.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_state.dart';
import 'package:nivo/features/home/presentation/views/daily_check_in_view.dart';
import 'package:nivo/features/home/presentation/widgets/daily_mood_card.dart';
import 'package:nivo/features/home/presentation/widgets/featured_rec_card.dart';
import 'package:nivo/features/home/presentation/widgets/home_greeting_banner.dart';
import 'package:nivo/features/home/presentation/widgets/study_productivity_toggle_card.dart';
import 'package:nivo/features/home/presentation/widgets/today_overview_card.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/features/library/presentation/cubit/library_cubit.dart';
import 'package:nivo/features/main_shell/presentation/cubit/main_shell_cubit.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_cubit.dart';
import 'package:nivo/features/profile_settings/presentation/cubit/profile_settings_cubit.dart';
import 'package:nivo/generated/l10n.dart';

/// Concise NVIO Home Dashboard composing modular cards with staggered entrances.
class HomeView extends StatelessWidget {
  const HomeView({
    super.key,
    required this.onOpenTab,
    this.onOpenAnalytics,
    this.onOpenRecommendations,
  });

  final ValueChanged<int> onOpenTab;
  final VoidCallback? onOpenAnalytics;
  final VoidCallback? onOpenRecommendations;

  void _openFocusSetup(BuildContext context, int? estimateScore) {
    final focusCubit = context.read<FocusSessionCubit>()
      ..prepareNewSession()
      ..syncEstimateScore(estimateScore);
    Navigator.of(context).push(
      buildFocusRoute(
        context: context,
        cubit: focusCubit,
        page: const SessionSetupView(),
      ),
    );
  }

  void _openSessionHistory(BuildContext context) {
    final focusCubit = context.read<FocusSessionCubit>();
    Navigator.of(context).push(
      buildFocusRoute(
        context: context,
        cubit: focusCubit,
        page: const SessionHistoryView(),
      ),
    );
  }

  void _openSessionDetailsById(BuildContext context, String sessionId) {
    final focusCubit = context.read<FocusSessionCubit>();
    final records = focusCubit.state.history;
    if (records.isEmpty) return;
    final match = records.firstWhere(
      (r) => r.id == sessionId,
      orElse: () => records.first,
    );
    focusCubit.viewRecordSummary(match);
    Navigator.of(context).push(
      buildFocusRoute(
        context: context,
        cubit: focusCubit,
        page: const SessionSummaryView(),
      ),
    );
  }

  void _openDailyCheckIn(BuildContext context) {
    final cubit = context.read<HomeUiCubit>();
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: disableAnimations
            ? Duration.zero
            : const Duration(milliseconds: 320),
        reverseTransitionDuration: disableAnimations
            ? Duration.zero
            : const Duration(milliseconds: 260),
        pageBuilder: (_, _, _) => BlocProvider.value(
          value: cubit,
          child: const DailyCheckInView(),
        ),
        transitionsBuilder: (_, animation, _, child) {
          final curved =
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: Offset(isRtl ? -0.06 : 0.06, 0),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final customName =
        context.watch<ProfileSettingsCubit>().state.customDisplayName.trim();
    final authName = context.read<AuthCubit>().currentUser?.displayName?.trim();
    final userName = customName.isNotEmpty
        ? customName
        : ((authName != null && authName.isNotEmpty)
            ? authName
            : s.homeDefaultUserName);
    final sessionsHistory = context.watch<FocusSessionCubit>().state.history;
    final plannerState = context.watch<PlannerCubit>().state;
    final priorityAreas = context.watch<GrowthCubit>().state.priorityAreas;
    final metrics = HomeDashboardMetrics.compute(
      sessions: sessionsHistory,
      planner: plannerState,
      priorityAreas: priorityAreas,
      s: s,
      isArabic: isArabic,
    );
    final recs = metrics.recommendations;

    return BlocBuilder<HomeUiCubit, HomeUiState>(
      builder: (context, state) {
        final cubit = context.read<HomeUiCubit>();
        final featuredRec = recs[state.featuredRecIndex % recs.length];

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 28.h),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  StaggeredSpringEntrance(
                    index: 0,
                    child: HomeGreetingBanner(
                      userName: userName,
                      streakDays: state.streakDays,
                    ),
                  ),
                  14.h.ph,
                  StaggeredSpringEntrance(
                    index: 1,
                    child: DailyMoodCard(
                      mood: state.mood,
                      energy: state.energy,
                      mentalLoad: state.mentalLoad,
                      isMentalLoadExpanded: state.isMentalLoadExpanded,
                      onMoodSelected: cubit.selectMood,
                      onEnergySelected: cubit.selectEnergy,
                      onMentalLoadSelected: cubit.selectMentalLoad,
                      onToggleMentalLoad: cubit.toggleMentalLoadExpanded,
                    ),
                  ),
                  14.h.ph,
                  StaggeredSpringEntrance(
                    index: 2,
                    child: TodayOverviewCard(
                      tasks: metrics.todayTasks,
                      priorityLabels: metrics.priorityLabels,
                      completedSessionsToday: metrics.completedSessionsToday,
                      nearestDeadlineTitle: metrics.nearestDeadlineTitle,
                      nearestDeadlineDaysLeft: metrics.nearestDeadlineDaysLeft,
                      onOpenPlanner: () =>
                          onOpenTab(MainShellCubit.plannerIndex),
                      onStartFocus: () =>
                          _openFocusSetup(context, state.checkIn?.score),
                      onTalkToNevo: () => onOpenTab(MainShellCubit.nevoIndex),
                    ),
                  ),
                  14.h.ph,
                  StaggeredSpringEntrance(
                    index: 3,
                    child: FeaturedRecCard(
                      recommendation: featuredRec,
                      isSaved: state.savedRecIds.contains(featuredRec.id),
                      isHelpful: state.helpfulRecIds.contains(featuredRec.id),
                      onSave: () {
                        cubit.saveRecommendationToLibrary(featuredRec.id);
                        final libCubit = context.read<LibraryCubit>();
                        final exists = libCubit.state.items
                            .any((i) => i.title == featuredRec.title);
                        if (!exists) {
                          libCubit.addResource(
                            title: featuredRec.title,
                            note: featuredRec.howText,
                            type: ResourceType.note,
                            areaId: priorityAreas.isNotEmpty
                                ? priorityAreas.first
                                : null,
                          );
                        }
                        AppSnackBar.showSuccess(
                          context,
                          s.homeRecSavedFeedback,
                        );
                      },
                      onHelpful: () {
                        cubit.markRecommendationHelpful(featuredRec.id);
                        AppSnackBar.showSuccess(
                          context,
                          s.homeRecHelpfulFeedback,
                        );
                      },
                      onDismiss: () {
                        cubit.nextRecommendation(recs.length);
                        AppSnackBar.showInfo(
                          context,
                          s.homeRecSkippedFeedback,
                        );
                      },
                      onMyAreas: () => onOpenTab(MainShellCubit.growthIndex),
                    ),
                  ),
                  14.h.ph,
                  StaggeredSpringEntrance(
                    index: 4,
                    child: StudyProductivityToggleCard(
                      state: state,
                      metrics: metrics,
                      onToggle: cubit.toggleStudySectionExpanded,
                      onOpenCheckIn: () => _openDailyCheckIn(context),
                      onStartSession: () =>
                          _openFocusSetup(context, state.checkIn?.score),
                      onRecTap: (_) => onOpenRecommendations != null
                          ? onOpenRecommendations!()
                          : onOpenTab(MainShellCubit.libraryIndex),
                      onAllRecsTap: onOpenRecommendations ??
                          () => onOpenTab(MainShellCubit.libraryIndex),
                      onAnalyticsTap: onOpenAnalytics ??
                          () => onOpenTab(MainShellCubit.growthIndex),
                      onHistoryTap: () => _openSessionHistory(context),
                      onSessionDetailsTap: (session) =>
                          _openSessionDetailsById(context, session.id),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
