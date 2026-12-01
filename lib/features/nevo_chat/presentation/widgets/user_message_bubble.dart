import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';

/// End-aligned softly accent-tinted user chat bubble with spring pop-in.
class UserMessageBubble extends StatelessWidget {
  const UserMessageBubble({
    super.key,
    required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final bubble = Align(
      alignment: AlignmentDirectional.centerEnd,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.78,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 11.h),
          decoration: BoxDecoration(
            color: palette.accentSoftFill,
            borderRadius: BorderRadiusDirectional.only(
              topStart: Radius.circular(20.r),
              topEnd: Radius.circular(6.r),
              bottomStart: Radius.circular(20.r),
              bottomEnd: Radius.circular(20.r),
            ),
            border: Border.all(
              color: palette.accentBorder.withValues(alpha: 0.25),
              width: 0.8.w,
            ),
          ),
          child: Text(
            text,
            textAlign: TextAlign.start,
            style: AppTextStyles.font14Medium.copyWith(
              color: palette.titleColor,
              height: 1.48,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
      ),
    );

    if (disableAnimations) return bubble;
    return bubble
        .animate()
        .fadeIn(duration: 240.ms)
        .slideX(
          begin: isRtl ? -0.10 : 0.10,
          end: 0,
          duration: 320.ms,
          curve: Curves.easeOutBack,
        )
        .scale(
          begin: const Offset(0.94, 0.94),
          end: const Offset(1, 1),
          duration: 320.ms,
          curve: Curves.easeOutBack,
        );
  }
}
