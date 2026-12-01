import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Account & Data card providing Reset Demo Data, danger-styled Logout, and
/// subtle app version footer.
class AccountActionsCard extends StatelessWidget {
  const AccountActionsCard({
    super.key,
    required this.onResetDemoTap,
    required this.onLogoutTap,
  });

  final VoidCallback onResetDemoTap;
  final VoidCallback onLogoutTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NvioCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                s.profileAccountTitle,
                style: AppTextStyles.font16Bold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
              12.h.ph,
              BouncyTap(
                onTap: onResetDemoTap,
                child: Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: palette.elevatedSurface,
                    borderRadius: BorderRadius.circular(14.r),
                    border:
                        Border.all(color: palette.elevatedBorder, width: 1.w),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.refresh_rounded,
                        size: 20.sp,
                        color: palette.infoColor,
                      ),
                      12.w.pw,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.profileResetDemoTitle,
                              style: AppTextStyles.font14SemiBold.copyWith(
                                color: palette.titleColor,
                                letterSpacing: isRtl ? 0 : null,
                              ),
                            ),
                            2.h.ph,
                            Text(
                              s.profileResetDemoSubtitle,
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
                ),
              ),
              12.h.ph,
              BouncyTap(
                onTap: onLogoutTap,
                child: Container(
                  height: 46.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: palette.errorSoftFill,
                    borderRadius: BorderRadius.circular(100.r),
                    border: Border.all(
                      color: palette.errorColor.withValues(alpha: 0.50),
                      width: 1.w,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.logout_rounded,
                        size: 18.sp,
                        color: palette.errorColor,
                      ),
                      8.w.pw,
                      Text(
                        s.profileLogoutButton,
                        style: AppTextStyles.font14Bold.copyWith(
                          color: palette.errorColor,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        16.h.ph,
        Text(
          s.profileAppVersion,
          textAlign: TextAlign.center,
          style: AppTextStyles.font12Regular.copyWith(
            color: palette.mutedColor,
          ),
        ),
      ],
    );
  }
}
