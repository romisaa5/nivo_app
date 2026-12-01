import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Appearance card featuring an animated Sun <-> Moon icon morph and a
/// 2-option sliding segmented toggle between Dark and Light modes.
class AppearanceThemeCard extends StatelessWidget {
  const AppearanceThemeCard({
    super.key,
    required this.isDarkMode,
    required this.onThemeSelected,
  });

  final bool isDarkMode;
  final ValueChanged<ThemeMode> onThemeSelected;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final activeIndex = isDarkMode ? 0 : 1;

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: palette.accentSoftFill,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: AnimatedSwitcher(
                  duration: disableAnimations
                      ? Duration.zero
                      : const Duration(milliseconds: 360),
                  switchInCurve: Curves.easeOutBack,
                  switchOutCurve: Curves.easeInCubic,
                  transitionBuilder: (child, animation) {
                    return RotationTransition(
                      turns: Tween<double>(begin: 0.72, end: 1.0)
                          .animate(animation),
                      child: ScaleTransition(
                        scale: animation,
                        child: FadeTransition(opacity: animation, child: child),
                      ),
                    );
                  },
                  child: Icon(
                    isDarkMode
                        ? Icons.nightlight_round
                        : Icons.wb_sunny_rounded,
                    key: ValueKey<bool>(isDarkMode),
                    size: 20.sp,
                    color: isDarkMode
                        ? palette.accentLight
                        : palette.warningColor,
                  ),
                ),
              ),
              12.w.pw,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.profileAppearanceTitle,
                      style: AppTextStyles.font16Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                    2.h.ph,
                    Text(
                      s.profileAppearanceSubtitle,
                      style: AppTextStyles.font12Regular.copyWith(
                        color: palette.mutedColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          14.h.ph,
          Container(
            height: 44.h,
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: palette.elevatedSurface,
              borderRadius: BorderRadius.circular(100.r),
              border: Border.all(color: palette.elevatedBorder, width: 1.w),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final slotWidth = constraints.maxWidth / 2;

                return Stack(
                  children: [
                    AnimatedPositionedDirectional(
                      duration: disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 320),
                      curve: Curves.easeOutBack,
                      start: activeIndex * slotWidth,
                      top: 0,
                      bottom: 0,
                      width: slotWidth,
                      child: Container(
                        decoration: BoxDecoration(
                          color: palette.accentPrimary,
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _ThemeOption(
                            label: s.profileThemeDark,
                            isSelected: isDarkMode,
                            onTap: () {
                              if (isDarkMode) return;
                              HapticFeedback.lightImpact();
                              onThemeSelected(ThemeMode.dark);
                            },
                          ),
                        ),
                        Expanded(
                          child: _ThemeOption(
                            label: s.profileThemeLight,
                            isSelected: !isDarkMode,
                            onTap: () {
                              if (!isDarkMode) return;
                              HapticFeedback.lightImpact();
                              onThemeSelected(ThemeMode.light);
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: AnimatedScale(
          scale: isSelected ? 1.03 : 0.97,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutBack,
          child: Text(
            label,
            style: AppTextStyles.font14SemiBold.copyWith(
              color: isSelected ? palette.onAccent : palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
      ),
    );
  }
}
