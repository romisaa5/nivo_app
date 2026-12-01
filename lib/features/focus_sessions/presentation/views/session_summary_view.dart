import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_state.dart';
import 'package:nivo/features/focus_sessions/presentation/navigation/focus_route_transitions.dart';
import 'package:nivo/features/focus_sessions/presentation/views/session_history_view.dart';
import 'package:nivo/features/focus_sessions/presentation/views/session_setup_view.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/before_after_comparison_cards.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/nevo_comparison_card.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/next_step_rec_card.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/session_conditions_card.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/summary_hero_banner.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/summary_stats_grid.dart';
import 'package:nivo/features/home/data/mock_home_data.dart';

/// Screen 4 displaying the completed or abandoned session summary, stats,
/// before/after comparisons, conditions, and next-step actions.
class SessionSummaryView extends StatelessWidget {
  const SessionSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final nextRec = MockHomeData.recommendations(isArabic)[1];

    return Scaffold(
      backgroundColor: palette.scaffoldBackground,
      body: SafeArea(
        child: BlocBuilder<FocusSessionCubit, FocusSessionState>(
          builder: (context, state) {
            final cubit = context.read<FocusSessionCubit>();
            final record = state.activeRecord ?? state.history.first;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 28.h),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SummaryHeroBanner(record: record),
                      14.h.ph,
                      SummaryStatsGrid(record: record),
                      if (!record.isAbandoned) ...[
                        14.h.ph,
                        StaggeredSpringEntrance(
                          index: 1,
                          child: NevoComparisonCard(record: record),
                        ),
                      ],
                      14.h.ph,
                      StaggeredSpringEntrance(
                        index: 2,
                        child: BeforeAfterComparisonCards(record: record),
                      ),
                      14.h.ph,
                      StaggeredSpringEntrance(
                        index: 3,
                        child: SessionConditionsCard(record: record),
                      ),
                      14.h.ph,
                      StaggeredSpringEntrance(
                        index: 4,
                        child: NextStepRecCard(
                          recommendation: nextRec,
                          onHomeTap: () => Navigator.of(context)
                              .popUntil((route) => route.isFirst),
                          onNewSessionTap: () {
                            cubit.prepareNewSession();
                            Navigator.of(context).pushReplacement(
                              buildFocusRoute(
                                context: context,
                                cubit: cubit,
                                page: const SessionSetupView(),
                              ),
                            );
                          },
                          onHistoryTap: () {
                            Navigator.of(context).push(
                              buildFocusRoute(
                                context: context,
                                cubit: cubit,
                                page: const SessionHistoryView(),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
