import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/generated/l10n.dart';

/// Clean AppBar for [RecommendationsView] with Back button, title, compact
/// "Interests" pill trigger, and Info button.
class RecsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const RecsAppBar({
    super.key,
    required this.onInterestsTap,
    required this.onInfoTap,
  });

  final VoidCallback onInterestsTap;
  final VoidCallback onInfoTap;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 6);

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return AppBar(
      backgroundColor: palette.appBarBackground,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1, color: palette.dividerColor),
      ),
      title: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Row(
          children: [
            BouncyTap(
              onTap: () => Navigator.of(context).maybePop(),
              child: Container(
                width: 36.w,
                height: 36.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: palette.cardBackground,
                  border: Border.all(color: palette.cardBorder, width: 1.w),
                ),
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 16.sp,
                  color: palette.titleColor,
                ),
              ),
            ),
            10.w.pw,
            Expanded(
              child: Text(
                s.recsTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.font18Bold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
            8.w.pw,
            BouncyTap(
              onTap: onInterestsTap,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
                decoration: BoxDecoration(
                  color: palette.accentSoftFill,
                  borderRadius: BorderRadius.circular(100.r),
                  border: Border.all(color: palette.accentBorder, width: 1.w),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.tune_rounded,
                      size: 14.sp,
                      color: palette.accentLight,
                    ),
                    5.w.pw,
                    Text(
                      s.recsInterestsPill,
                      style: AppTextStyles.font12Bold.copyWith(
                        color: palette.accentLight,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            6.w.pw,
            Tooltip(
              message: s.recsHowTitle,
              child: BouncyTap(
                onTap: onInfoTap,
                child: Container(
                  width: 34.w,
                  height: 34.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: palette.cardBackground,
                    border: Border.all(color: palette.cardBorder, width: 1.w),
                  ),
                  child: Icon(
                    Icons.info_outline_rounded,
                    size: 18.sp,
                    color: palette.mutedColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
