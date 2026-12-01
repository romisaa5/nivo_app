import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/generated/l10n.dart';

/// 5-tab NVIO bottom navigation bar featuring a sliding morphing pill
/// indicator, bouncy elastic icon hop, haptic feedback, and crisp label reveal.
class NvioBottomNavBar extends StatelessWidget {
  const NvioBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final items = [
      (
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
        label: s.shellTabHome,
      ),
      (
        icon: Icons.chat_bubble_outline_rounded,
        activeIcon: Icons.chat_bubble_rounded,
        label: s.shellTabNevo,
      ),
      (
        icon: Icons.spa_outlined,
        activeIcon: Icons.spa_rounded,
        label: s.shellTabGrowth,
      ),
      (
        icon: Icons.schedule_outlined,
        activeIcon: Icons.schedule_rounded,
        label: s.shellTabPlanner,
      ),
      (
        icon: Icons.view_column_outlined,
        activeIcon: Icons.view_column_rounded,
        label: s.shellTabLibrary,
      ),
      (
        icon: Icons.person_outline_rounded,
        activeIcon: Icons.person_rounded,
        label: s.shellTabProfile,
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: palette.navBarBackground,
        border: Border(
          top: BorderSide(color: palette.dividerColor, width: 1.w),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final slotWidth = constraints.maxWidth / items.length;
              final pillWidth = math.min(48.w, slotWidth - 8.w);
              final pillStart =
                  (currentIndex * slotWidth) + ((slotWidth - pillWidth) / 2);

              return SizedBox(
                height: 54.h,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    AnimatedPositionedDirectional(
                      duration: disableAnimations
                          ? Duration.zero
                          : const Duration(milliseconds: 380),
                      curve: Curves.easeOutBack,
                      start: pillStart,
                      top: 0,
                      width: pillWidth,
                      height: 31.h,
                      child: Container(
                        decoration: BoxDecoration(
                          color: palette.navBarActivePill,
                          borderRadius: BorderRadius.circular(100.r),
                          border: Border.all(
                            color: palette.accentBorder.withValues(alpha: 0.45),
                            width: 1.w,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: palette.accentLight.withValues(alpha: 0.24),
                              blurRadius: 12.r,
                              offset: Offset(0, 2.h),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      children: List.generate(items.length, (index) {
                        final item = items[index];
                        final isSelected = index == currentIndex;

                        return Expanded(
                          child: _NavBarItem(
                            icon: item.icon,
                            activeIcon: item.activeIcon,
                            label: item.label,
                            isSelected: isSelected,
                            disableAnimations: disableAnimations,
                            onTap: () {
                              HapticFeedback.lightImpact();
                              onTap(index);
                            },
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatefulWidget {
  const _NavBarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isSelected,
    required this.disableAnimations,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isSelected;
  final bool disableAnimations;
  final VoidCallback onTap;

  @override
  State<_NavBarItem> createState() => _NavBarItemState();
}

class _NavBarItemState extends State<_NavBarItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _hopController;

  @override
  void initState() {
    super.initState();
    _hopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 560),
    );
  }

  @override
  void didUpdateWidget(covariant _NavBarItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected &&
        !oldWidget.isSelected &&
        !widget.disableAnimations) {
      _hopController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _hopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final labelDuration = widget.disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 220);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 31.h,
            child: Center(
              child: AnimatedBuilder(
                animation: _hopController,
                builder: (context, child) {
                  if (widget.disableAnimations) {
                    return Transform.scale(
                      scale: widget.isSelected ? 1.08 : 1.0,
                      child: child,
                    );
                  }

                  final t = _hopController.value;
                  final isHopping = t > 0 && t < 1;
                  late final double offsetY;
                  late final double scale;
                  if (isHopping) {
                    if (t < 0.25) {
                      final p = Curves.easeOut.transform(t / 0.25);
                      offsetY = -4.0 * p;
                      scale = 1.0 + (0.22 * p);
                    } else {
                      final p =
                          Curves.elasticOut.transform((t - 0.25) / 0.75);
                      offsetY = -4.0 * (1.0 - p);
                      scale = 1.22 - (0.14 * p);
                    }
                  } else {
                    offsetY = 0.0;
                    scale = widget.isSelected ? 1.08 : 1.0;
                  }

                  return Transform.translate(
                    offset: Offset(0, offsetY),
                    child: Transform.scale(scale: scale, child: child),
                  );
                },
                child: Icon(
                  widget.isSelected ? widget.activeIcon : widget.icon,
                  size: 20.sp,
                  color: widget.isSelected
                      ? palette.titleColor
                      : palette.mutedColor,
                ),
              ),
            ),
          ),
          4.h.ph,
          AnimatedOpacity(
            duration: labelDuration,
            opacity: widget.isSelected ? 1.0 : 0.72,
            child: AnimatedScale(
              duration: labelDuration,
              curve: Curves.easeOutBack,
              scale: widget.isSelected ? 1.0 : 0.94,
              child: Text(
                widget.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: (widget.isSelected
                        ? AppTextStyles.font12Bold
                        : AppTextStyles.font12Regular)
                    .copyWith(
                  fontSize: 11.sp,
                  color: widget.isSelected
                      ? palette.titleColor
                      : palette.mutedColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
