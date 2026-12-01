import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_state.dart';
import 'package:nivo/features/focus_sessions/presentation/navigation/focus_route_transitions.dart';
import 'package:nivo/features/focus_sessions/presentation/views/session_summary_view.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/session_history_tile.dart';
import 'package:nivo/generated/l10n.dart';

/// Screen 5 displaying a staggered chronological list of focus sessions (newest
/// first) or a supportive Nevo empty state.
class SessionHistoryView extends StatelessWidget {
  const SessionHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Scaffold(
      backgroundColor: palette.scaffoldBackground,
      body: SafeArea(
        child: BlocBuilder<FocusSessionCubit, FocusSessionState>(
          builder: (context, state) {
            final cubit = context.read<FocusSessionCubit>();
            final sessions = state.history;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 28.h),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        s.focusHistoryTitle,
                        style: AppTextStyles.font24Bold.copyWith(
                          color: palette.titleColor,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                      14.h.ph,
                      if (sessions.isEmpty)
                        NvioCard(
                          child: NevoMascotBubble(
                            message: s.focusHistoryEmpty,
                            mascotSize: 80,
                          ),
                        )
                      else
                        for (int i = 0; i < sessions.length; i++) ...[
                          StaggeredSpringEntrance(
                            index: i,
                            child: SessionHistoryTile(
                              record: sessions[i],
                              onDetailsTap: () {
                                cubit.viewRecordSummary(sessions[i]);
                                Navigator.of(context).push(
                                  buildFocusRoute(
                                    context: context,
                                    cubit: cubit,
                                    page: const SessionSummaryView(),
                                  ),
                                );
                              },
                            ),
                          ),
                          if (i < sessions.length - 1) 12.h.ph,
                        ],
                      20.h.ph,
                      BouncyTap(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          height: 46.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: palette.elevatedSurface,
                            borderRadius: BorderRadius.circular(100.r),
                            border: Border.all(
                              color: palette.elevatedBorder,
                              width: 1.w,
                            ),
                          ),
                          child: Text(
                            s.focusBackButton,
                            style: AppTextStyles.font14SemiBold.copyWith(
                              color: palette.bodyColor,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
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
