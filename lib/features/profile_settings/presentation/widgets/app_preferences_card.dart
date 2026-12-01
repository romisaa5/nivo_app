import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/generated/l10n.dart';

/// App preferences card hosting Reduce Animations, Daily Check-in Reminder,
/// and My Priorities & Areas navigation.
class AppPreferencesCard extends StatelessWidget {
  const AppPreferencesCard({
    super.key,
    required this.reduceAnimations,
    required this.dailyReminderEnabled,
    required this.onReduceAnimationsChanged,
    required this.onDailyReminderChanged,
    required this.onOpenPriorities,
  });

  final bool reduceAnimations;
  final bool dailyReminderEnabled;
  final ValueChanged<bool> onReduceAnimationsChanged;
  final ValueChanged<bool> onDailyReminderChanged;
  final VoidCallback onOpenPriorities;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.profilePreferencesTitle,
            style: AppTextStyles.font16Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          12.h.ph,
          _SwitchPreferenceRow(
            icon: Icons.motion_photos_off_outlined,
            iconColor: palette.accentLight,
            title: s.profileReduceAnimationsTitle,
            subtitle: s.profileReduceAnimationsSubtitle,
            value: reduceAnimations,
            onChanged: (v) {
              HapticFeedback.selectionClick();
              onReduceAnimationsChanged(v);
            },
          ),
          10.h.ph,
          Divider(color: palette.dividerColor, height: 1),
          10.h.ph,
          _SwitchPreferenceRow(
            icon: Icons.notifications_active_outlined,
            iconColor: palette.warningColor,
            title: s.profileDailyReminderTitle,
            subtitle: s.profileDailyReminderSubtitle,
            value: dailyReminderEnabled,
            onChanged: (v) {
              HapticFeedback.selectionClick();
              onDailyReminderChanged(v);
            },
          ),
          10.h.ph,
          Divider(color: palette.dividerColor, height: 1),
          10.h.ph,
          BouncyTap(
            onTap: onOpenPriorities,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Row(
                children: [
                  Container(
                    width: 38.w,
                    height: 38.w,
                    decoration: BoxDecoration(
                      color: palette.successSoftFill,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(
                      Icons.spa_outlined,
                      size: 19.sp,
                      color: palette.successColor,
                    ),
                  ),
                  12.w.pw,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.profilePrioritiesRowTitle,
                          style: AppTextStyles.font14SemiBold.copyWith(
                            color: palette.titleColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                        2.h.ph,
                        Text(
                          s.profilePrioritiesRowSubtitle,
                          style: AppTextStyles.font12Regular.copyWith(
                            color: palette.mutedColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 15.sp,
                    color: palette.mutedColor,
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

class _SwitchPreferenceRow extends StatelessWidget {
  const _SwitchPreferenceRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Row(
      children: [
        Container(
          width: 38.w,
          height: 38.w,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(icon, size: 19.sp, color: iconColor),
        ),
        12.w.pw,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.font14SemiBold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
              2.h.ph,
              Text(
                subtitle,
                style: AppTextStyles.font12Regular.copyWith(
                  color: palette.mutedColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ],
          ),
        ),
        8.w.pw,
        Switch.adaptive(
          value: value,
          onChanged: onChanged,
          activeThumbColor: palette.onAccent,
          activeTrackColor: palette.accentPrimary,
        ),
      ],
    );
  }
}
