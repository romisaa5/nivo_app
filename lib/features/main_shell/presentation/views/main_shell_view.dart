import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/routing/nvio_sub_routes.dart';
import 'package:nivo/core/routing/routes.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/theme/theme_manager/theme_cubit.dart';
import 'package:nivo/core/theme/theme_manager/theme_extensions.dart';
import 'package:nivo/features/analytics/presentation/cubit/analytics_cubit.dart';
import 'package:nivo/features/authentication/manager/cubit/auth_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/navigation/focus_route_transitions.dart';
import 'package:nivo/features/focus_sessions/presentation/views/session_history_view.dart';
import 'package:nivo/features/focus_sessions/presentation/views/session_setup_view.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_cubit.dart';
import 'package:nivo/features/growth/presentation/views/growth_view.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_cubit.dart';
import 'package:nivo/features/home/presentation/views/home_view.dart';
import 'package:nivo/features/library/presentation/cubit/library_cubit.dart';
import 'package:nivo/features/library/presentation/cubit/library_state.dart';
import 'package:nivo/features/library/presentation/views/library_view.dart';
import 'package:nivo/features/main_shell/presentation/cubit/main_shell_cubit.dart';
import 'package:nivo/features/main_shell/presentation/widgets/custom_confirm_sheet.dart';
import 'package:nivo/features/main_shell/presentation/widgets/nvio_bottom_nav_bar.dart';
import 'package:nivo/features/nevo_chat/presentation/cubit/nevo_chat_cubit.dart';
import 'package:nivo/features/nevo_chat/presentation/views/nevo_chat_view.dart';
import 'package:nivo/features/planner/data/models/planner_completed_session.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_cubit.dart';
import 'package:nivo/features/planner/presentation/views/planner_view.dart';
import 'package:nivo/features/profile_settings/presentation/cubit/profile_settings_cubit.dart';
import 'package:nivo/features/profile_settings/presentation/views/profile_settings_view.dart';
import 'package:nivo/features/recommendations/presentation/cubit/recommendations_cubit.dart';
import 'package:nivo/generated/l10n.dart';

/// Top-level 5-tab application shell hosting the Home dashboard and peer tabs.
class MainShellView extends StatelessWidget {
  const MainShellView({super.key});

  Future<void> _handleResetDemo(BuildContext context) async {
    final s = S.of(context);
    final confirmed = await CustomConfirmSheet.show(
      context,
      title: s.shellResetDemoTitle,
      description: s.shellResetDemoDescription,
      confirmLabel: s.shellResetDemoConfirm,
      cancelLabel: s.shellCancel,
    );
    if (!confirmed || !context.mounted) return;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    context.read<HomeUiCubit>().resetDemo();
    context.read<NevoChatCubit>().resetChat();
    context.read<GrowthCubit>().resetDemo(isArabic);
    context.read<LibraryCubit>().resetDemo(isArabic);
    context.read<PlannerCubit>().resetDemo(isArabic);
    context.read<AnalyticsCubit>().resetDemo();
    context.read<RecommendationsCubit>().resetAll();
    AppSnackBar.showSuccess(context, s.shellDemoResetDone);
  }

  Future<void> _handleLogout(BuildContext context) async {
    final s = S.of(context);
    final confirmed = await CustomConfirmSheet.show(
      context,
      title: s.shellLogoutTitle,
      description: s.shellLogoutDescription,
      confirmLabel: s.shellLogoutConfirm,
      cancelLabel: s.shellCancel,
      isDestructive: true,
    );
    if (!confirmed || !context.mounted) return;
    context.read<ProfileSettingsCubit>().clearUserScopedProfile();
    await context.read<AuthCubit>().signOut();
    if (!context.mounted) return;
    context.go(Routes.login);
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return _ShellCloudSyncGate(
      child: MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MainShellCubit()),
        BlocProvider(create: (_) => HomeUiCubit()),
        BlocProvider(create: (_) => NevoChatCubit()),
        BlocProvider(create: (_) => FocusSessionCubit(isArabic: isArabic)),
        BlocProvider(create: (_) => GrowthCubit(isArabic: isArabic)),
        BlocProvider(create: (_) => LibraryCubit(isArabic: isArabic)),
        BlocProvider(create: (_) => PlannerCubit(isArabic: isArabic)),
        BlocProvider(create: (_) => AnalyticsCubit()),
        BlocProvider(create: (_) => RecommendationsCubit()),
      ],
      child: Builder(
        builder: (context) {
          final palette = NvioPalette.of(context);
          final disableAnimations = MediaQuery.disableAnimationsOf(context);
          final isRtl = Directionality.of(context) == TextDirection.rtl;
          final overlayStyle = context.isDarkMode
              ? SystemUiOverlayStyle.light
              : SystemUiOverlayStyle.dark;

          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: overlayStyle,
            child: BlocBuilder<MainShellCubit, int>(
              builder: (context, currentIndex) {
                final tabBody = switch (currentIndex) {
                  0 => HomeView(
                    key: const ValueKey('tab_home'),
                    onOpenTab: (idx) =>
                        context.read<MainShellCubit>().selectTab(idx),
                    onOpenAnalytics: () => NvioSubRoutes.openAnalytics(context),
                    onOpenRecommendations: () =>
                        NvioSubRoutes.openRecommendations(context),
                  ),
                  1 => NevoChatView(
                    key: const ValueKey('tab_nevo'),
                    onOpenTab: (idx) =>
                        context.read<MainShellCubit>().selectTab(idx),
                  ),
                  2 => BlocBuilder<LibraryCubit, LibraryState>(
                    key: const ValueKey('tab_growth'),
                    builder: (context, libraryState) => GrowthView(
                      libraryCountForArea: libraryState.countForArea,
                      onOpenLibraryByArea: (areaId) {
                        context.read<LibraryCubit>().selectAreaFilter(areaId);
                        context.read<MainShellCubit>().selectTab(
                          MainShellCubit.libraryIndex,
                        );
                      },
                      onSaveRecToLibrary: (rec) => context
                          .read<LibraryCubit>()
                          .saveRecommendation(rec, isArabic),
                      onOpenAllRecs: () =>
                          NvioSubRoutes.openRecommendations(context),
                      onOpenAnalytics: () =>
                          NvioSubRoutes.openAnalytics(context),
                    ),
                  ),
                  3 => Builder(
                    key: const ValueKey('tab_planner'),
                    builder: (context) {
                      final growthState = context.watch<GrowthCubit>().state;
                      final homeState = context.watch<HomeUiCubit>().state;
                      final history =
                          context.watch<FocusSessionCubit>().state.history;
                      final now = DateTime.now();
                      final todaySessions = history
                          .where(
                            (r) =>
                                !r.isAbandoned &&
                                r.createdAt.year == now.year &&
                                r.createdAt.month == now.month &&
                                r.createdAt.day == now.day,
                          )
                          .map(
                            (r) => PlannerCompletedSession(
                              id: r.id,
                              label: (r.goal != null &&
                                      r.goal!.trim().isNotEmpty)
                                  ? r.goal!.trim()
                                  : r.title,
                              durationMinutes:
                                  (r.actualSeconds / 60).round().clamp(1, 300),
                            ),
                          )
                          .toList();

                      return PlannerView(
                        activeAreas: growthState.activeAreas,
                        priorityAreas: growthState.priorityAreas,
                        completedSessionsToday: todaySessions,
                        stressLevel: homeState.checkIn?.stressLevel,
                        energyLevel: homeState.energy,
                        onTalkToNevo: () => context
                            .read<MainShellCubit>()
                            .selectTab(MainShellCubit.nevoIndex),
                        onGoToGrowth: () => context
                            .read<MainShellCubit>()
                            .selectTab(MainShellCubit.growthIndex),
                        onStartSession: () {
                          final focusCubit =
                              context.read<FocusSessionCubit>()
                                ..prepareNewSession()
                                ..syncEstimateScore(homeState.checkIn?.score);
                          Navigator.of(context).push(
                            buildFocusRoute(
                              context: context,
                              cubit: focusCubit,
                              page: const SessionSetupView(),
                            ),
                          );
                        },
                        onOpenHistory: () {
                          final focusCubit = context.read<FocusSessionCubit>();
                          Navigator.of(context).push(
                            buildFocusRoute(
                              context: context,
                              cubit: focusCubit,
                              page: const SessionHistoryView(),
                            ),
                          );
                        },
                        onOpenAnalytics: () =>
                            NvioSubRoutes.openAnalytics(context),
                      );
                    },
                  ),
                  4 => const LibraryView(key: ValueKey('tab_library')),
                  _ => ProfileSettingsView(
                    key: const ValueKey('tab_profile'),
                    onOpenTab: (idx) =>
                        context.read<MainShellCubit>().selectTab(idx),
                    onResetDemoTap: () => _handleResetDemo(context),
                    onLogoutTap: () => _handleLogout(context),
                  ),
                };

                return Scaffold(
                  backgroundColor: palette.scaffoldBackground,
                  body: SafeArea(
                    bottom: false,
                    child: AnimatedSwitcher(
                      duration: disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 260),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (child, animation) {
                        final dx = isRtl ? -0.04 : 0.04;
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: Offset(dx, 0),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: tabBody,
                    ),
                  ),
                  bottomNavigationBar: NvioBottomNavBar(
                    currentIndex: currentIndex,
                    onTap: (index) =>
                        context.read<MainShellCubit>().selectTab(index),
                  ),
                );
              },
            ),
          );
        },
      ),
      ),
    );
  }
}

class _ShellCloudSyncGate extends StatefulWidget {
  const _ShellCloudSyncGate({required this.child});

  final Widget child;

  @override
  State<_ShellCloudSyncGate> createState() => _ShellCloudSyncGateState();
}

class _ShellCloudSyncGateState extends State<_ShellCloudSyncGate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ProfileSettingsCubit>().syncFromCloud(
            context.read<ThemeCubit>(),
          );
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
