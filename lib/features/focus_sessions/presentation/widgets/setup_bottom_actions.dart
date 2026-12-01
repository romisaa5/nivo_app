import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/generated/l10n.dart';

/// Bottom action buttons for [SessionSetupView]: Start Focus Session and Back.
class SetupBottomActions extends StatelessWidget {
  const SetupBottomActions({
    super.key,
    required this.onStartTap,
    required this.onBackTap,
  });

  final VoidCallback onStartTap;
  final VoidCallback onBackTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BouncyTap(
          onTap: onStartTap,
          child: Container(
            height: 50.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: palette.accentPrimary,
              borderRadius: BorderRadius.circular(100.r),
            ),
            child: Text(
              s.focusStartButton,
              style: AppTextStyles.font16Bold.copyWith(
                color: palette.onAccent,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ),
        ),
        10.h.ph,
        BouncyTap(
          onTap: onBackTap,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Text(
              s.focusBackButton,
              textAlign: TextAlign.center,
              style: AppTextStyles.font14Medium.copyWith(
                color: palette.mutedColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
