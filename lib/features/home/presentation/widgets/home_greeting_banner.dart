import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/generated/l10n.dart';

/// Displays formatted today's date, user greeting, and animated study streak
/// pill with continuous subtle flame pulse.
class HomeGreetingBanner extends StatelessWidget {
  const HomeGreetingBanner({
    super.key,
    required this.userName,
    required this.streakDays,
  });

  final String userName;
  final int streakDays;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final locale = Localizations.localeOf(context).languageCode;
    final formattedDate =
        DateFormat('EEEE، d MMMM', locale).format(DateTime.now());

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                formattedDate,
                style: AppTextStyles.font12Regular.copyWith(
                  fontSize: 12.5.sp,
                  color: palette.mutedColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
              2.h.ph,
              Text(
                s.homeGreeting(userName),
                style: AppTextStyles.font24Bold.copyWith(
                  color: palette.titleColor,
                  height: 1.25,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ],
          ),
        ),
        if (streakDays > 0) ...[
          12.w.pw,
          _StreakPill(
            label: s.homeStreakLabel(streakDays),
            disableAnimations: disableAnimations,
          ),
        ],
      ],
    );
  }
}

class _StreakPill extends StatelessWidget {
  const _StreakPill({
    required this.label,
    required this.disableAnimations,
  });

  final String label;
  final bool disableAnimations;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final rawFlame = Icon(
      Icons.local_fire_department_rounded,
      size: 16.sp,
      color: palette.warningColor,
    );

    final flame = disableAnimations
        ? rawFlame
        : rawFlame
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .scale(
              begin: const Offset(1.0, 1.0),
              end: const Offset(1.15, 1.15),
              duration: 1100.ms,
              curve: Curves.easeInOutSine,
            );

    final pill = Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
      decoration: BoxDecoration(
        color: palette.streakBackground,
        borderRadius: BorderRadius.circular(100.r),
        border: Border.all(color: palette.streakBorder, width: 1.w),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          flame,
          6.w.pw,
          Text(
            label,
            style: AppTextStyles.font12SemiBold.copyWith(
              color: palette.streakText,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ),
    );

    if (disableAnimations) return pill;
    return pill
        .animate()
        .fadeIn(duration: 380.ms)
        .scale(begin: const Offset(0.90, 0.90), curve: Curves.easeOutBack);
  }
}
