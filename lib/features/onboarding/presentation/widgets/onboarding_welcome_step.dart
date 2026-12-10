import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/floating_mascot.dart';
import 'package:nivo/generated/l10n.dart';

/// Step 0: Centered Nevo welcome mascot, greeting copy, and entry actions.
class OnboardingWelcomeStep extends StatelessWidget {
  const OnboardingWelcomeStep({
    super.key,
    required this.onStart,
    required this.onHaveAccount,
  });

  final VoidCallback onStart;
  final VoidCallback onHaveAccount;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(child: FloatingMascot(size: 168)),
        18.h.ph,
        Text(
          s.onboardingWelcomeTitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.font24Bold.copyWith(
            color: palette.titleColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        10.h.ph,
        Text(
          s.onboardingWelcomeSubtitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.font14Regular.copyWith(
            color: palette.bodyColor,
            height: 1.65,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        26.h.ph,
        Center(
          child: BouncyTap(
            onTap: onStart,
            child: Container(
              constraints: BoxConstraints(minWidth: 220.w),
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 28.w,
                vertical: 14.h,
              ),
              decoration: BoxDecoration(
                color: palette.accentPrimary,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Text(
                s.onboardingWelcomeStartButton,
                textAlign: TextAlign.center,
                style: AppTextStyles.font14Bold.copyWith(
                  color: palette.onAccent,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ),
        ),
        10.h.ph,
        Center(
          child: BouncyTap(
            onTap: onHaveAccount,
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 18.w,
                vertical: 10.h,
              ),
              child: Text(
                s.onboardingHaveAccount,
                textAlign: TextAlign.center,
                style: AppTextStyles.font14SemiBold.copyWith(
                  color: palette.accentLight,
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
