import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/home/data/models/recommendation_model.dart';
import 'package:nivo/features/home/data/models/study_session_model.dart';
import 'package:nivo/features/home/data/models/weekly_study_day_model.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_state.dart';
import 'package:nivo/features/home/presentation/widgets/analytics_teaser_card.dart';
import 'package:nivo/features/home/presentation/widgets/productivity_hero_card.dart';
import 'package:nivo/features/home/presentation/widgets/ready_to_study_card.dart';
import 'package:nivo/features/home/presentation/widgets/recent_sessions_card.dart';
import 'package:nivo/features/home/presentation/widgets/today_recs_teaser_card.dart';
import 'package:nivo/features/home/presentation/widgets/weekly_stats_grid.dart';
import 'package:nivo/features/home/presentation/widgets/weekly_study_chart_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Toggleable "Study & Productivity" card expanding smoothly to reveal all 7
/// analytics, check-in, and session modules.
class StudyProductivityToggleCard extends StatelessWidget {
  const StudyProductivityToggleCard({
    super.key,
    required this.state,
    required this.recommendations,
    required this.weeklyDays,
    required this.recentSessions,
    required this.onToggle,
    required this.onOpenCheckIn,
    required this.onStartSession,
    required this.onRecTap,
    required this.onAllRecsTap,
    required this.onAnalyticsTap,
    required this.onHistoryTap,
    required this.onSessionDetailsTap,
  });

  final HomeUiState state;
  final List<RecommendationModel> recommendations;
  final List<WeeklyStudyDayModel> weeklyDays;
  final List<StudySessionModel> recentSessions;
  final VoidCallback onToggle;
  final VoidCallback onOpenCheckIn;
  final VoidCallback onStartSession;
  final ValueChanged<RecommendationModel> onRecTap;
  final VoidCallback onAllRecsTap;
  final VoidCallback onAnalyticsTap;
  final VoidCallback onHistoryTap;
  final ValueChanged<StudySessionModel> onSessionDetailsTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final isExpanded = state.isStudySectionExpanded;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NvioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      s.homeStudySectionTitle,
                      style: AppTextStyles.font18Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                  12.w.pw,
                  BouncyTap(
                    onTap: onToggle,
                    child: AnimatedContainer(
                      duration: disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 220),
                      padding: EdgeInsets.symmetric(
                        horizontal: 24.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: isExpanded
                            ? palette.accentSoftFill
                            : palette.elevatedSurface,
                        borderRadius: BorderRadius.circular(100.r),
                        border: Border.all(
                          color: isExpanded
                              ? palette.accentBorder
                              : palette.elevatedBorder,
                          width: 1.w,
                        ),
                      ),
                      child: Text(
                        isExpanded ? s.homeHideButton : s.homeShowButton,
                        style: AppTextStyles.font14SemiBold.copyWith(
                          color: isExpanded
                              ? palette.accentLight
                              : palette.bodyColor,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              AnimatedCrossFade(
                duration: disableAnimations
                    ? Duration.zero
                    : const Duration(milliseconds: 280),
                sizeCurve: Curves.easeOutCubic,
                crossFadeState: isExpanded
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                firstChild: Padding(
                  padding: EdgeInsets.only(top: 10.h),
                  child: Text(
                    s.homeStudyCollapsedSubtitle,
                    style: AppTextStyles.font13Regular.copyWith(
                      color: palette.mutedColor,
                      height: 1.5,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
                secondChild: const SizedBox.shrink(),
              ),
            ],
          ),
        ),
        AnimatedSize(
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 360),
          curve: Curves.easeOutCubic,
          alignment: AlignmentDirectional.topCenter,
          child: isExpanded
              ? Padding(
                  padding: EdgeInsets.only(top: 14.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ProductivityHeroCard(
                        checkIn: state.checkIn,
                        onOpenCheckIn: onOpenCheckIn,
                      ),
                      14.h.ph,
                      ReadyToStudyCard(onStartSession: onStartSession),
                      14.h.ph,
                      TodayRecsTeaserCard(
                        recommendations: recommendations,
                        onItemTap: onRecTap,
                        onAllRecsTap: onAllRecsTap,
                      ),
                      14.h.ph,
                      WeeklyStatsGrid(
                        weeklySessionsCount: state.weeklySessionsCount,
                        weeklyStudyTotalMinutes: state.weeklyStudyTotalMinutes,
                        goalsAchieved: state.goalsAchieved,
                        goalsTotal: state.goalsTotal,
                        avgFocus: state.avgFocus,
                      ),
                      14.h.ph,
                      WeeklyStudyChartCard(days: weeklyDays),
                      14.h.ph,
                      AnalyticsTeaserCard(
                        completedSessions: state.completedTotalSessions,
                        unlockTarget: state.unlockTargetSessions,
                        onActionTap: onAnalyticsTap,
                      ),
                      14.h.ph,
                      RecentSessionsCard(
                        sessions: recentSessions,
                        onAllHistoryTap: onHistoryTap,
                        onSessionDetailsTap: onSessionDetailsTap,
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
