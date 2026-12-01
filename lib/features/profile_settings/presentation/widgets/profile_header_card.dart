import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/floating_mascot.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/generated/l10n.dart';

/// Hero profile header card featuring interactive Nevo avatar, name, email,
/// quick mini-stats pills, and an Edit Profile trigger.
class ProfileHeaderCard extends StatefulWidget {
  const ProfileHeaderCard({
    super.key,
    required this.displayName,
    required this.email,
    required this.totalSessions,
    required this.streakDays,
    required this.activePriorities,
    required this.onEditTap,
  });

  final String displayName;
  final String email;
  final int totalSessions;
  final int streakDays;
  final int activePriorities;
  final VoidCallback onEditTap;

  @override
  State<ProfileHeaderCard> createState() => _ProfileHeaderCardState();
}

class _ProfileHeaderCardState extends State<ProfileHeaderCard> {
  int _avatarTapCount = 0;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return NvioCard(
      style: NvioCardStyle.heroGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: palette.accentBorder, width: 1.5.w),
                  color: palette.elevatedSurface,
                ),
                child: FloatingMascot(
                  size: 64,
                  reactionKey: _avatarTapCount,
                  onTap: () => setState(() => _avatarTapCount++),
                ),
              ),
              14.w.pw,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.font20Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                    2.h.ph,
                    Text(
                      widget.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.font13Regular.copyWith(
                        color: palette.mutedColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          14.h.ph,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              NvioChip(
                label: s.profileStatSessions(widget.totalSessions),
                variant: NvioChipVariant.experimental,
                icon: Icons.timer_outlined,
              ),
              NvioChip(
                label: s.profileStatStreak(widget.streakDays),
                variant: NvioChipVariant.warning,
                icon: Icons.local_fire_department_rounded,
              ),
              NvioChip(
                label: s.profileStatPriorities(widget.activePriorities),
                variant: NvioChipVariant.ok,
                icon: Icons.spa_outlined,
              ),
            ],
          ),
          16.h.ph,
          BouncyTap(
            onTap: widget.onEditTap,
            child: Container(
              height: 44.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: palette.elevatedSurface,
                borderRadius: BorderRadius.circular(100.r),
                border: Border.all(color: palette.elevatedBorder, width: 1.w),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.edit_outlined,
                    size: 17.sp,
                    color: palette.accentLight,
                  ),
                  8.w.pw,
                  Text(
                    s.profileEditButton,
                    style: AppTextStyles.font14SemiBold.copyWith(
                      color: palette.titleColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
