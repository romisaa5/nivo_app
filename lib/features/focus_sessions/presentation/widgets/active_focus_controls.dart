import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/generated/l10n.dart';

/// Action controls for the active focus session: Finish Early, Stop Session,
/// and 1x/60x demo speed toggle.
class ActiveFocusControls extends StatelessWidget {
  const ActiveFocusControls({
    super.key,
    required this.isFastMode,
    required this.onFinishEarly,
    required this.onAbandonTap,
    required this.onToggleSpeed,
  });

  final bool isFastMode;
  final VoidCallback onFinishEarly;
  final VoidCallback onAbandonTap;
  final VoidCallback onToggleSpeed;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BouncyTap(
          onTap: onFinishEarly,
          child: Container(
            height: 48.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: palette.elevatedSurface,
              borderRadius: BorderRadius.circular(100.r),
              border: Border.all(color: palette.elevatedBorder, width: 1.w),
            ),
            child: Text(
              s.focusFinishEarlyButton,
              style: AppTextStyles.font14Bold.copyWith(
                color: palette.titleColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ),
        ),
        12.h.ph,
        BouncyTap(
          onTap: onAbandonTap,
          child: Container(
            height: 48.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: palette.errorSoftFill,
              borderRadius: BorderRadius.circular(100.r),
              border: Border.all(
                color: palette.errorColor.withValues(alpha: 0.55),
                width: 1.w,
              ),
            ),
            child: Text(
              s.focusAbandonButton,
              style: AppTextStyles.font14Bold.copyWith(
                color: palette.errorColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ),
        ),
        12.h.ph,
        BouncyTap(
          onTap: onToggleSpeed,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            child: Text(
              isFastMode
                  ? s.focusSpeedToggleFast
                  : s.focusSpeedToggleNormal,
              textAlign: TextAlign.center,
              style: AppTextStyles.font13Regular.copyWith(
                fontWeight: FontWeight.w600,
                color: isFastMode ? palette.warningColor : palette.mutedColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
