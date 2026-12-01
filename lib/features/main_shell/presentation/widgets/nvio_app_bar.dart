import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/utils/app_images.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/generated/l10n.dart';

/// Sticky blurred top app bar featuring the NVIO logo, Nevo avatar,
/// Reset Demo trigger, and Logout trigger.
class NvioAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NvioAppBar({
    super.key,
    required this.onResetDemoTap,
    required this.onLogoutTap,
  });

  final VoidCallback onResetDemoTap;
  final VoidCallback onLogoutTap;

  @override
  Size get preferredSize => Size.fromHeight(60.h);

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: palette.appBarBackground,
            border: Border(
              bottom: BorderSide(color: palette.dividerColor, width: 1.w),
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: SizedBox(
              height: 58.h,
              child: Padding(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
                child: Row(
                  children: [
                    Container(
                      width: 34.w,
                      height: 34.w,
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: palette.elevatedSurface,
                        border: Border.all(
                          color: palette.accentBorder,
                          width: 1.w,
                        ),
                      ),
                      child: Image.asset(
                        AppImages.nivoMascot,
                        fit: BoxFit.contain,
                      ),
                    ),
                    8.w.pw,
                    RichText(
                      text: TextSpan(
                        style: AppTextStyles.font18Bold.copyWith(
                          letterSpacing: 1.1,
                        ),
                        children: [
                          TextSpan(
                            text: 'NVI',
                            style: TextStyle(color: palette.titleColor),
                          ),
                          TextSpan(
                            text: 'O',
                            style: TextStyle(color: palette.accentLight),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    BouncyTap(
                      onTap: onResetDemoTap,
                      child: Tooltip(
                        message: s.shellResetDemoTooltip,
                        child: Padding(
                          padding: EdgeInsets.all(8.w),
                          child: Icon(
                            Icons.refresh_rounded,
                            color: palette.mutedColor,
                            size: 22.sp,
                          ),
                        ),
                      ),
                    ),
                    4.w.pw,
                    BouncyTap(
                      onTap: onLogoutTap,
                      child: Tooltip(
                        message: s.shellLogoutTooltip,
                        child: Padding(
                          padding: EdgeInsets.all(8.w),
                          child: Icon(
                            Icons.logout_rounded,
                            color: palette.mutedColor,
                            size: 22.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
