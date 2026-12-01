import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_state.dart';
import 'package:nivo/features/focus_sessions/presentation/navigation/focus_route_transitions.dart';
import 'package:nivo/features/focus_sessions/presentation/views/active_focus_view.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/pre_session_rec_card.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/pre_session_state_card.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/session_config_card.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/setup_bottom_actions.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/setup_header_section.dart';
import 'package:nivo/features/home/data/mock_home_data.dart';

/// Screen 1 of the Focus Sessions flow allowing goal, task, duration, and
/// pre-session state configuration before starting the live focus timer.
class SessionSetupView extends StatefulWidget {
  const SessionSetupView({super.key});

  @override
  State<SessionSetupView> createState() => _SessionSetupViewState();
}

class _SessionSetupViewState extends State<SessionSetupView> {
  late final TextEditingController _goalController;

  @override
  void initState() {
    super.initState();
    _goalController = TextEditingController(
      text: context.read<FocusSessionCubit>().state.goal,
    );
  }

  @override
  void dispose() {
    _goalController.dispose();
    super.dispose();
  }

  void _startSession() {
    final cubit = context.read<FocusSessionCubit>();
    cubit.startSession();
    Navigator.of(context).push(
      buildFocusRoute(
        context: context,
        cubit: cubit,
        page: const ActiveFocusView(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final recs = MockHomeData.recommendations(isArabic);

    return Scaffold(
      backgroundColor: palette.scaffoldBackground,
      body: SafeArea(
        child: BlocBuilder<FocusSessionCubit, FocusSessionState>(
          builder: (context, state) {
            final cubit = context.read<FocusSessionCubit>();

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 28.h),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      StaggeredSpringEntrance(
                        index: 0,
                        child: SetupHeaderSection(state: state),
                      ),
                      14.h.ph,
                      StaggeredSpringEntrance(
                        index: 1,
                        child: SessionConfigCard(
                          goalController: _goalController,
                          selectedTaskType: state.taskType,
                          selectedDuration: state.durationMinutes,
                          onGoalChanged: cubit.updateGoal,
                          onTaskTypeSelected: cubit.selectTaskType,
                          onDurationSelected: cubit.selectDuration,
                        ),
                      ),
                      14.h.ph,
                      StaggeredSpringEntrance(
                        index: 2,
                        child: PreSessionStateCard(
                          stressLevel: state.stressLevel,
                          energyLevel: state.energyLevel,
                          phoneLocation: state.phoneLocation,
                          caffeineStatus: state.caffeineStatus,
                          hungerStatus: state.hungerStatus,
                          onStressSelected: cubit.selectStress,
                          onEnergySelected: cubit.selectEnergy,
                          onPhoneSelected: cubit.selectPhoneLocation,
                          onCaffeineSelected: cubit.selectCaffeineStatus,
                          onHungerSelected: cubit.selectHungerStatus,
                        ),
                      ),
                      14.h.ph,
                      StaggeredSpringEntrance(
                        index: 3,
                        child: PreSessionRecCard(
                          recommendations: recs,
                          onItemTap: (rec) =>
                              AppSnackBar.showInfo(context, rec.howText),
                        ),
                      ),
                      20.h.ph,
                      SetupBottomActions(
                        onStartTap: _startSession,
                        onBackTap: () => Navigator.of(context).pop(),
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
