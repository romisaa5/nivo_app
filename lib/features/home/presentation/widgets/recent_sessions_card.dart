import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/home/data/models/study_session_model.dart';
import 'package:nivo/features/home/presentation/widgets/session_preview_tile.dart';
import 'package:nivo/generated/l10n.dart';

/// Card listing up to 3 recent study sessions with history link and empty
/// state support.
class RecentSessionsCard extends StatelessWidget {
  const RecentSessionsCard({
    super.key,
    required this.sessions,
    required this.onAllHistoryTap,
    required this.onSessionDetailsTap,
  });

  final List<StudySessionModel> sessions;
  final VoidCallback onAllHistoryTap;
  final ValueChanged<StudySessionModel> onSessionDetailsTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final visible = sessions.take(3).toList();

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.homeRecentSessionsTitle,
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              8.w.pw,
              BouncyTap(
                onTap: onAllHistoryTap,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
                  decoration: BoxDecoration(
                    color: palette.elevatedSurface,
                    borderRadius: BorderRadius.circular(100.r),
                    border:
                        Border.all(color: palette.elevatedBorder, width: 1.w),
                  ),
                  child: Text(
                    s.homeAllHistoryButton,
                    style: AppTextStyles.font12SemiBold.copyWith(
                      color: palette.bodyColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
          14.h.ph,
          if (visible.isEmpty)
            NevoMascotBubble(
              message: s.homeSessionEmptyBubble,
              mascotSize: 72,
            )
          else ...[
            for (int i = 0; i < visible.length; i++) ...[
              StaggeredSpringEntrance(
                index: i,
                child: SessionPreviewTile(
                  session: visible[i],
                  onDetailsTap: () => onSessionDetailsTap(visible[i]),
                ),
              ),
              if (i < visible.length - 1) 10.h.ph,
            ],
          ],
          12.h.ph,
          Text(
            s.homeSessionDisclaimer,
            style: AppTextStyles.font12Regular.copyWith(
              color: palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ),
    );
  }
}
