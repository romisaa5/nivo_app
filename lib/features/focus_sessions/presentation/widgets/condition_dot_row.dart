import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';

/// Reusable 5-dot condition meter whose active dots light up sequentially with
/// a staggered pop animation.
class ConditionDotRow extends StatelessWidget {
  const ConditionDotRow({
    super.key,
    required this.label,
    required this.value,
    required this.activeColor,
    this.maxDots = 5,
  });

  final String label;
  final int value;
  final Color activeColor;
  final int maxDots;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.font14Medium.copyWith(
              color: palette.bodyColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(maxDots, (index) {
            final isLit = index < value;
            final dot = Container(
              width: 11.w,
              height: 11.w,
              margin: EdgeInsetsDirectional.only(start: index == 0 ? 0 : 6.w),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isLit ? activeColor : palette.elevatedBorder,
              ),
            );

            if (!isLit || disableAnimations) return dot;
            return dot.animate().scale(
                  begin: const Offset(0.4, 0.4),
                  end: const Offset(1.0, 1.0),
                  delay: (index * 75).ms,
                  duration: 320.ms,
                  curve: Curves.easeOutBack,
                );
          }),
        ),
        10.w.pw,
        Text(
          '$value/$maxDots',
          style: AppTextStyles.font12Bold.copyWith(
            color: palette.mutedColor,
          ),
        ),
      ],
    );
  }
}
