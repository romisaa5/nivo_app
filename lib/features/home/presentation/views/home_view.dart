import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/authentication/manager/cubit/auth_cubit.dart';
import 'package:nivo/features/home/data/mock_home_data.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_cubit.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_state.dart';
import 'package:nivo/features/home/presentation/views/daily_check_in_view.dart';
import 'package:nivo/features/home/presentation/widgets/daily_mood_card.dart';
import 'package:nivo/features/home/presentation/widgets/featured_rec_card.dart';
import 'package:nivo/features/home/presentation/widgets/home_greeting_banner.dart';
import 'package:nivo/features/home/presentation/widgets/study_productivity_toggle_card.dart';
import 'package:nivo/features/home/presentation/widgets/today_overview_card.dart';
import 'package:nivo/features/main_shell/presentation/cubit/main_shell_cubit.dart';
import 'package:nivo/generated/l10n.dart';

/// Concise NVIO Home Dashboard composing modular cards with staggered entrances.
class HomeView extends StatelessWidget {
  const HomeView({super.key, required this.onOpenTab});

  final ValueChanged<int> onOpenTab;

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
    final authName = context.read<AuthCubit>().currentUser?.displayName?.trim();
    final userName = (authName != null && authName.isNotEmpty)
        ? authName
        : s.homeDefaultUserName;
    final tasks = MockHomeData.todayTasks(isArabic);
    final recs = MockHomeData.recommendations(isArabic);
    final weeklyDays = MockHomeData.weeklyStudyDays(isArabic);
    final sessions = MockHomeData.recentSessions(isArabic);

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
                      tasks: tasks,
                      completedSessionsToday: state.completedSessionsToday,
                      nearestDeadlineTitle: tasks.first.title,
                      nearestDeadlineDaysLeft: state.nearestDeadlineDaysLeft,
                      onOpenPlanner: () =>
                          onOpenTab(MainShellCubit.plannerIndex),
                      onStartFocus: () => AppSnackBar.showInfo(
                        context,
                        s.homeReadyToStudyBubble,
                      ),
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
                      recommendations: recs,
                      weeklyDays: weeklyDays,
                      recentSessions: sessions,
                      onToggle: cubit.toggleStudySectionExpanded,
                      onOpenCheckIn: () => _openDailyCheckIn(context),
                      onStartSession: () => AppSnackBar.showInfo(
                        context,
                        s.homeReadyToStudyBubble,
                      ),
                      onRecTap: (_) => onOpenTab(MainShellCubit.libraryIndex),
                      onAllRecsTap: () =>
                          onOpenTab(MainShellCubit.libraryIndex),
                      onAnalyticsTap: () =>
                          onOpenTab(MainShellCubit.growthIndex),
                      onHistoryTap: () =>
                          onOpenTab(MainShellCubit.libraryIndex),
                      onSessionDetailsTap: (session) => AppSnackBar.showInfo(
                        context,
                        '${session.title} — ${session.actualDurationLabel}',
                      ),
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
