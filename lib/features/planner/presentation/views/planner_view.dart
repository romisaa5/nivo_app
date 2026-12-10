import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/planner/data/models/planner_completed_session.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_cubit.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_state.dart';
import 'package:nivo/features/planner/presentation/widgets/add_deadline_bottom_sheet.dart';
import 'package:nivo/features/planner/presentation/widgets/add_plan_bottom_sheet.dart';
import 'package:nivo/features/planner/presentation/widgets/daily_capacity_card.dart';
import 'package:nivo/features/planner/presentation/widgets/deadlines_list_section.dart';
import 'package:nivo/features/planner/presentation/widgets/lighten_plan_banner.dart';
import 'package:nivo/features/planner/presentation/widgets/planner_header.dart';
import 'package:nivo/features/planner/presentation/widgets/planner_plan_tab.dart';
import 'package:nivo/features/planner/presentation/widgets/planner_tab_switcher.dart';
import 'package:nivo/generated/l10n.dart';

/// Calm Planner ("المخطط") tab balancing realistic daily capacity,
/// Today & Upcoming tasks, completed focus sessions, and deadlines.
class PlannerView extends StatelessWidget {
  const PlannerView({
    super.key,
    required this.activeAreas,
    required this.priorityAreas,
    required this.completedSessionsToday,
    this.stressLevel,
    this.energyLevel,
    required this.onTalkToNevo,
    required this.onGoToGrowth,
    required this.onStartSession,
    required this.onOpenHistory,
    required this.onOpenAnalytics,
  });

  final Set<LifeAreaId> activeAreas;
  final List<LifeAreaId> priorityAreas;
  final List<PlannerCompletedSession> completedSessionsToday;
  final int? stressLevel, energyLevel;
  final VoidCallback onTalkToNevo, onGoToGrowth, onStartSession;
  final VoidCallback onOpenHistory, onOpenAnalytics;

  void _openAddSheet(BuildContext context, PlannerSubTab tab) {
    if (tab == PlannerSubTab.deadlines) {
      AddDeadlineBottomSheet.show(context);
      return;
    }
    AddPlanBottomSheet.show(
      context,
      activeAreas: activeAreas,
      priorityAreas: priorityAreas,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final disableAnim = MediaQuery.disableAnimationsOf(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final showLighten = (stressLevel ?? 0) >= 4 && (energyLevel ?? 5) <= 2;

    return BlocBuilder<PlannerCubit, PlannerState>(
      builder: (context, state) {
        final cubit = context.read<PlannerCubit>();
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 14.h, 16.w, 28.h),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PlannerHeader(
                    onTalkToNevo: onTalkToNevo,
                    onAddTap: () => _openAddSheet(context, state.activeTab),
                  ),
                  14.h.ph,
                  LightenPlanBanner(
                    isVisible: showLighten && !state.isLightenDismissed,
                    onLightenTap: () {
                      cubit.lightenPlan(priorityAreas);
                      AppSnackBar.showSuccess(
                        context,
                        s.plannerLightenedSnackbar,
                      );
                    },
                    onDismissTap: cubit.dismissLightenBanner,
                  ),
                  DailyCapacityCard(
                    availableHours: state.availableHours,
                    usedMinutes: state.todayActiveMinutes,
                    capacityMinutes: state.capacityMinutes,
                    priorityAreas: priorityAreas,
                    onHoursSelected: cubit.selectAvailableHours,
                    onGoToGrowthTap: onGoToGrowth,
                  ),
                  16.h.ph,
                  PlannerTabSwitcher(
                    activeTab: state.activeTab,
                    onTabSelected: cubit.selectTab,
                  ),
                  16.h.ph,
                  AnimatedSwitcher(
                    duration: disableAnim
                        ? Duration.zero
                        : const Duration(milliseconds: 280),
                    switchInCurve: Curves.easeOutCubic,
                    transitionBuilder: (child, anim) => FadeTransition(
                      opacity: anim,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: Offset(isRtl ? -0.04 : 0.04, 0),
                          end: Offset.zero,
                        ).animate(anim),
                        child: child,
                      ),
                    ),
                    child: state.activeTab == PlannerSubTab.myPlan
                        ? PlannerPlanTab(
                            key: const ValueKey('planner_plan_tab'),
                            state: state,
                            cubit: cubit,
                            completedSessionsToday: completedSessionsToday,
                            onOpenAddSheet: () =>
                                _openAddSheet(context, PlannerSubTab.myPlan),
                            onStartSession: onStartSession,
                            onOpenHistory: onOpenHistory,
                            onOpenAnalytics: onOpenAnalytics,
                          )
                        : DeadlinesListSection(
                            key: const ValueKey('planner_deadlines_tab'),
                            deadlines: state.sortedDeadlines,
                            onDeleteDeadline: cubit.deleteDeadline,
                            onOpenAddDeadline: () =>
                                AddDeadlineBottomSheet.show(context),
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
