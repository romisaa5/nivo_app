import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_state.dart';
import 'package:nivo/features/focus_sessions/presentation/navigation/focus_route_transitions.dart';
import 'package:nivo/features/focus_sessions/presentation/views/post_session_view.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/active_focus_controls.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/active_session_top_bar.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/active_timer_ring.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/interactive_nevo_cheer.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/speed_demo_badge.dart';
import 'package:nivo/features/main_shell/presentation/widgets/custom_confirm_sheet.dart';
import 'package:nivo/generated/l10n.dart';

/// Screen 2 of the Focus Sessions flow showing the live countdown ring,
/// optional 60x demo badge, interactive Nevo cheer card, and session controls.
class ActiveFocusView extends StatelessWidget {
  const ActiveFocusView({super.key});

  void _goToPostSession(BuildContext context) {
    final cubit = context.read<FocusSessionCubit>();
    Navigator.of(context).pushReplacement(
      buildFocusRoute(
        context: context,
        cubit: cubit,
        page: const PostSessionView(),
      ),
    );
  }

  Future<void> _confirmAbandon(BuildContext context) async {
    final s = S.of(context);
    final confirmed = await CustomConfirmSheet.show(
      context,
      title: s.focusAbandonConfirmTitle,
      description: s.focusAbandonConfirmDesc,
      confirmLabel: s.focusAbandonConfirmYes,
      cancelLabel: s.shellCancel,
      isDestructive: true,
    );
    if (!confirmed || !context.mounted) return;
    context.read<FocusSessionCubit>().abandonSession();
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmAbandon(context);
      },
      child: Scaffold(
        backgroundColor: palette.scaffoldBackground,
        appBar: const ActiveSessionTopBar(),
        body: BlocConsumer<FocusSessionCubit, FocusSessionState>(
          listenWhen: (prev, curr) =>
              (!prev.isCompleted && curr.isCompleted) ||
              (!prev.isAbandoned && curr.isAbandoned),
          listener: (context, _) => _goToPostSession(context),
          builder: (context, state) {
            final cubit = context.read<FocusSessionCubit>();
            final title = state.hasGoal
                ? state.goal.trim()
                : state.taskType.label(s);

            return SafeArea(
              top: false,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 28.h),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        StaggeredSpringEntrance(
                          index: 0,
                          child: Column(
                            children: [
                              NvioChip(label: state.taskType.label(s)),
                              8.h.ph,
                              Text(
                                title,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.font18Bold.copyWith(
                                  color: palette.titleColor,
                                  letterSpacing: isRtl ? 0 : null,
                                ),
                              ),
                            ],
                          ),
                        ),
                        24.h.ph,
                        Center(
                          child: ActiveTimerRing(
                            plannedSeconds: state.plannedSeconds,
                            remainingSeconds: state.remainingSeconds,
                            isRunning: state.isTimerRunning,
                          ),
                        ),
                        Center(
                          child: SpeedDemoBadge(isVisible: state.isFastMode),
                        ),
                        20.h.ph,
                        StaggeredSpringEntrance(
                          index: 1,
                          child: InteractiveNevoCheer(
                            cheerIndex: state.cheerIndex,
                            onTapNevo: cubit.cycleCheerMessage,
                          ),
                        ),
                        22.h.ph,
                        StaggeredSpringEntrance(
                          index: 2,
                          child: ActiveFocusControls(
                            isFastMode: state.isFastMode,
                            onFinishEarly: cubit.finishEarly,
                            onAbandonTap: () => _confirmAbandon(context),
                            onToggleSpeed: cubit.toggleSpeedMode,
                          ),
                        ),
                      ],
                    ),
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
