import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/generated/l10n.dart';

/// Pop-in/out animated warning badge displayed when 60x demo speed is enabled.
class SpeedDemoBadge extends StatelessWidget {
  const SpeedDemoBadge({
    super.key,
    required this.isVisible,
  });

  final bool isVisible;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return AnimatedSwitcher(
      duration:
          disableAnimations ? Duration.zero : const Duration(milliseconds: 280),
      switchInCurve: Curves.easeOutBack,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.85, end: 1.0).animate(animation),
            child: child,
          ),
        );
      },
      child: isVisible
          ? Padding(
              key: const ValueKey('speed_demo_visible'),
              padding: EdgeInsets.only(top: 10.h),
              child: NvioChip(
                label: s.focusSpeedDemoBadge,
                variant: NvioChipVariant.warning,
                icon: Icons.bolt_rounded,
              ),
            )
          : SizedBox(
              key: const ValueKey('speed_demo_hidden'),
              height: 10.h,
            ),
    );
  }
}
