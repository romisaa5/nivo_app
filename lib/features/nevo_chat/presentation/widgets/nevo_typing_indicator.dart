import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/utils/app_images.dart';

/// Nevo chat bubble displaying 3 smoothly bouncing typing dots prior to a reply.
class NevoTypingIndicator extends StatelessWidget {
  const NevoTypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32.w,
          height: 32.w,
          padding: EdgeInsets.all(3.w),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: palette.cardBackground,
          ),
          child: Image.asset(AppImages.nivoMascot, fit: BoxFit.contain),
        ),
        10.w.pw,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 13.h),
          decoration: BoxDecoration(
            color: palette.cardBackground,
            borderRadius: BorderRadiusDirectional.only(
              topStart: Radius.circular(6.r),
              topEnd: Radius.circular(20.r),
              bottomStart: Radius.circular(20.r),
              bottomEnd: Radius.circular(20.r),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(3, (index) {
              final dot = Container(
                width: 7.w,
                height: 7.w,
                margin: EdgeInsetsDirectional.only(start: index == 0 ? 0 : 5.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: palette.accentLight,
                ),
              );

              if (disableAnimations) return dot;
              return dot
                  .animate(
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .slideY(
                    begin: 0,
                    end: -0.45,
                    delay: (index * 130).ms,
                    duration: 380.ms,
                    curve: Curves.easeInOutSine,
                  );
            }),
          ),
        ),
      ],
    );
  }
}
