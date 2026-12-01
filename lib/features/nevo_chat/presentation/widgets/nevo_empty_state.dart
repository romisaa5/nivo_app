import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/floating_mascot.dart';
import 'package:nivo/generated/l10n.dart';

/// Spacious empty-chat canvas with centered [FloatingMascot], a single warm
/// greeting line, and one horizontal scrollable row of starter prompt chips.
class NevoEmptyState extends StatelessWidget {
  const NevoEmptyState({
    super.key,
    required this.onPromptTap,
  });

  final ValueChanged<String> onPromptTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final starters = [
      (icon: Icons.explore_outlined, text: s.nevoPromptLost),
      (icon: Icons.favorite_border_rounded, text: s.nevoPromptVent),
      (icon: Icons.event_available_outlined, text: s.nevoPromptFridayStudy),
      (icon: Icons.auto_stories_outlined, text: s.nevoPromptAtomicHabits),
    ];

    final greeting = Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Text(
        s.nevoEmptyGreeting,
        textAlign: TextAlign.center,
        style: AppTextStyles.font18Bold.copyWith(
          color: palette.titleColor,
          height: 1.45,
          letterSpacing: isRtl ? 0 : null,
        ),
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const FloatingMascot(size: 112),
        18.h.ph,
        if (disableAnimations)
          greeting
        else
          greeting
              .animate()
              .fadeIn(duration: 300.ms)
              .slideY(begin: 0.12, end: 0, curve: Curves.easeOutBack),
        28.h.ph,
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            children: [
              for (int i = 0; i < starters.length; i++) ...[
                _StarterPromptCard(
                  icon: starters[i].icon,
                  label: starters[i].text,
                  order: i,
                  disableAnimations: disableAnimations,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onPromptTap(starters[i].text);
                  },
                ),
                if (i < starters.length - 1) 10.w.pw,
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _StarterPromptCard extends StatelessWidget {
  const _StarterPromptCard({
    required this.icon,
    required this.label,
    required this.order,
    required this.disableAnimations,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final int order;
  final bool disableAnimations;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final card = BouncyTap(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 220.w),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: palette.cardBackground,
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              color: palette.cardBorder.withValues(alpha: 0.8),
              width: 1.w,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 17.sp,
                color: palette.accentLight,
              ),
              8.w.pw,
              Flexible(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.font13Regular.copyWith(
                    color: palette.titleColor,
                    height: 1.35,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (disableAnimations) return card;
    return card
        .animate(delay: Duration(milliseconds: 70 + (55 * order)))
        .fadeIn(duration: 280.ms)
        .slideY(
          begin: 0.16,
          end: 0,
          duration: 340.ms,
          curve: Curves.easeOutBack,
        );
  }
}
