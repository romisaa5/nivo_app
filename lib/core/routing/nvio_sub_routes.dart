import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/features/analytics/presentation/cubit/analytics_cubit.dart';
import 'package:nivo/features/analytics/presentation/views/personal_analytics_view.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/views/session_setup_view.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_cubit.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_cubit.dart';
import 'package:nivo/features/home/presentation/views/daily_check_in_view.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/features/library/presentation/cubit/library_cubit.dart';
import 'package:nivo/features/main_shell/presentation/cubit/main_shell_cubit.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';
import 'package:nivo/features/recommendations/presentation/cubit/recommendations_cubit.dart';
import 'package:nivo/features/recommendations/presentation/views/recommendations_view.dart';

/// Shared navigation helpers launching standalone [PersonalAnalyticsView] and
/// [RecommendationsView] sub-screens with active shell Cubits preserved.
class NvioSubRoutes {
  const NvioSubRoutes._();

  static const String analyticsRouteName = '/analytics';
  static const String recsRouteName = '/recommendations';

  static PageRouteBuilder<void> _buildSlideRoute({
    required BuildContext originContext,
    required WidgetBuilder builder,
    String? name,
  }) {
    final disableAnimations = MediaQuery.disableAnimationsOf(originContext);
    final isRtl = Directionality.of(originContext) == TextDirection.rtl;

    final shellCubit = originContext.read<MainShellCubit>();
    final homeCubit = originContext.read<HomeUiCubit>();
    final focusCubit = originContext.read<FocusSessionCubit>();
    final growthCubit = originContext.read<GrowthCubit>();
    final libraryCubit = originContext.read<LibraryCubit>();
    final analyticsCubit = originContext.read<AnalyticsCubit>();
    final recsCubit = originContext.read<RecommendationsCubit>();

    return PageRouteBuilder<void>(
      settings: name == null ? null : RouteSettings(name: name),
      transitionDuration:
          disableAnimations ? Duration.zero : const Duration(milliseconds: 320),
      reverseTransitionDuration:
          disableAnimations ? Duration.zero : const Duration(milliseconds: 260),
      pageBuilder: (ctx, _, _) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: shellCubit),
          BlocProvider.value(value: homeCubit),
          BlocProvider.value(value: focusCubit),
          BlocProvider.value(value: growthCubit),
          BlocProvider.value(value: libraryCubit),
          BlocProvider.value(value: analyticsCubit),
          BlocProvider.value(value: recsCubit),
        ],
        child: Builder(builder: builder),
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
    );
  }

  static Future<void> openAnalytics(BuildContext context) {
    return Navigator.of(context).push(
      _buildSlideRoute(
        originContext: context,
        name: analyticsRouteName,
        builder: (routeContext) => PersonalAnalyticsView(
          onStartSession: () {
            final homeCubit = routeContext.read<HomeUiCubit>();
            final focusCubit = routeContext.read<FocusSessionCubit>()
              ..prepareNewSession()
              ..syncEstimateScore(homeCubit.state.checkIn?.score);
            Navigator.of(routeContext).push(
              _buildSlideRoute(
                originContext: routeContext,
                builder: (_) => BlocProvider.value(
                  value: focusCubit,
                  child: const SessionSetupView(),
                ),
              ),
            );
          },
          onSeeRecommendations: () => openRecommendations(routeContext),
        ),
      ),
    );
  }

  static Future<void> openRecommendations(BuildContext context) {
    return Navigator.of(context).push(
      _buildSlideRoute(
        originContext: context,
        name: recsRouteName,
        builder: (routeContext) {
          final isAr = Localizations.localeOf(routeContext).languageCode == 'ar';
          final homeState = routeContext.watch<HomeUiCubit>().state;
          final focusHistory =
              routeContext.watch<FocusSessionCubit>().state.history;
          final completedSessionsCount =
              focusHistory.where((r) => !r.isAbandoned).length;

          return RecommendationsView(
            sessionCount: completedSessionsCount,
            todayScore: homeState.checkIn?.score,
            onStartCheckIn: () {
              Navigator.of(routeContext).push(
                _buildSlideRoute(
                  originContext: routeContext,
                  builder: (_) => const DailyCheckInView(),
                ),
              );
            },
            onSaveToLibrary: (rec) {
              final type = switch (rec.format) {
                RecFormat.video => ResourceType.video,
                RecFormat.article => ResourceType.article,
                RecFormat.course => ResourceType.course,
                RecFormat.guide => ResourceType.note,
                RecFormat.exercise => ResourceType.note,
              };
              routeContext.read<LibraryCubit>().addResource(
                    title: rec.title(isAr),
                    note: rec.description(isAr),
                    type: type,
                    areaId: rec.areaId,
                  );
            },
            onOpenAnalytics: () => openAnalytics(routeContext),
            onOpenGrowth: () {
              routeContext
                  .read<MainShellCubit>()
                  .selectTab(MainShellCubit.growthIndex);
              Navigator.of(routeContext).popUntil((route) => route.isFirst);
            },
          );
        },
      ),
    );
  }
}
