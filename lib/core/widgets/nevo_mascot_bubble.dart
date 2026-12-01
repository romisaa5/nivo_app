import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/floating_mascot.dart';

/// Interactive Nevo robot mascot paired with a bouncy [AnimatedSwitcher]
/// speech bubble that reacts whenever [message] updates.
class NevoMascotBubble extends StatelessWidget {
  const NevoMascotBubble({
    super.key,
    required this.message,
    this.mascotSize = 86,
    this.onMascotTap,
  });

  final String message;
  final double mascotSize;
  final VoidCallback? onMascotTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        FloatingMascot(
          size: mascotSize,
          reactionKey: message,
          onTap: onMascotTap,
        ),
        10.w.pw,
        Expanded(
          child: AnimatedSwitcher(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 300),
            switchInCurve: Curves.easeOutBack,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.92, end: 1.0).animate(animation),
                  alignment: AlignmentDirectional.centerStart
                      .resolve(Directionality.of(context)),
                  child: child,
                ),
              );
            },
            child: Container(
              key: ValueKey<String>(message),
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: palette.speechBubbleBackground,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: palette.speechBubbleBorder,
                  width: 1.w,
                ),
              ),
              child: Text(
                message,
                textAlign: TextAlign.start,
                style: AppTextStyles.font13Regular.copyWith(
                  fontSize: 13.5.sp,
                  color: palette.speechBubbleText,
                  fontWeight: FontWeight.w500,
                  height: 1.45,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
