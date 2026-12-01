import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_state.dart';
import 'package:nivo/features/focus_sessions/presentation/navigation/focus_route_transitions.dart';
import 'package:nivo/features/focus_sessions/presentation/views/session_summary_view.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/abandoned_session_card.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/active_session_top_bar.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/completed_session_hero_card.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/post_session_reflection_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Screen 3 handling post-session reflection for completed sessions or logging/
/// discarding options for stopped sessions.
class PostSessionView extends StatelessWidget {
  const PostSessionView({super.key});

  String _formatSeconds(S s, int seconds) {
    if (seconds < 60) return s.focusSecondsShort(seconds);
    return s.focusMinutesShort((seconds / 60).round());
  }

  Future<void> _saveCompleted(BuildContext context, S s) async {
    final cubit = context.read<FocusSessionCubit>();
    final fallbackTitle = cubit.state.taskType.label(s);
    final record = await cubit.saveCompletedSession(fallbackTitle);
    if (record == null || !context.mounted) return;
    AppSnackBar.showSuccess(context, s.focusSavedSnackbar);
    Navigator.of(context).pushReplacement(
      buildFocusRoute(
        context: context,
        cubit: cubit,
        page: const SessionSummaryView(),
      ),
    );
  }

  void _logAbandoned(BuildContext context, S s) {
    final cubit = context.read<FocusSessionCubit>();
    cubit.logAbandonedSession(cubit.state.taskType.label(s));
    AppSnackBar.showInfo(context, s.focusSavedSnackbar);
    Navigator.of(context).pushReplacement(
      buildFocusRoute(
        context: context,
        cubit: cubit,
        page: const SessionSummaryView(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);

    return Scaffold(
      backgroundColor: palette.scaffoldBackground,
      appBar: const ActiveSessionTopBar(),
      body: SafeArea(
        top: false,
        child: BlocBuilder<FocusSessionCubit, FocusSessionState>(
          builder: (context, state) {
            final cubit = context.read<FocusSessionCubit>();
            final actualSeconds = state.elapsedSeconds > 0
                ? state.elapsedSeconds
                : (state.isAbandoned ? 30 : state.plannedSeconds);
            final pct = state.plannedSeconds > 0
                ? ((actualSeconds / state.plannedSeconds) * 100)
                    .round()
                    .clamp(0, 100)
                : 100;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 28.h),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: state.isAbandoned
                      ? StaggeredSpringEntrance(
                          index: 0,
                          child: AbandonedSessionCard(
                            actualDurationLabel:
                                _formatSeconds(s, actualSeconds),
                            onLogAbandoned: () => _logAbandoned(context, s),
                            onDiscard: () {
                              cubit.discardSession();
                              Navigator.of(context).pop();
                            },
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            CompletedSessionHeroCard(
                              completionPercent: pct,
                              actualLabel: _formatSeconds(s, actualSeconds),
                              plannedLabel:
                                  _formatSeconds(s, state.plannedSeconds),
                              taskTitle: state.hasGoal
                                  ? state.goal.trim()
                                  : state.taskType.label(s),
                              taskTypeLabel: state.taskType.label(s),
                            ),
                            14.h.ph,
                            StaggeredSpringEntrance(
                              index: 1,
                              child: PostSessionReflectionCard(
                                hasGoal: state.hasGoal,
                                breaksBucket: state.breaksBucket,
                                distractionsBucket: state.distractionsBucket,
                                goalOutcome: state.goalOutcome,
                                focusRating: state.focusRating,
                                difficultyRating: state.difficultyRating,
                                canSave: state.canSaveReflection,
                                isSaving: state.isSaving,
                                onBreaksSelected: cubit.selectBreaks,
                                onDistractionsSelected:
                                    cubit.selectDistractions,
                                onGoalOutcomeSelected: cubit.selectGoalOutcome,
                                onFocusSelected: cubit.selectFocusRating,
                                onDifficultyToggled:
                                    cubit.toggleDifficultyRating,
                                onSaveTap: () => _saveCompleted(context, s),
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
