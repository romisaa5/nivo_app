import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/generated/l10n.dart';

/// Clean AppBar for [PersonalAnalyticsView] with Back button, title,
/// Locked/Unlocked preview toggle chip, and Methodology info button.
class AnalyticsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AnalyticsAppBar({
    super.key,
    required this.isUnlockedPreview,
    this.onTogglePreview,
    required this.onInfoTap,
  });

  final bool isUnlockedPreview;
  final VoidCallback? onTogglePreview;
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
                s.analyticsTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.font18Bold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
            8.w.pw,
            if (onTogglePreview != null) ...[
              BouncyTap(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onTogglePreview!();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: isUnlockedPreview
                        ? palette.accentSoftFill
                        : palette.warningSoftFill,
                    borderRadius: BorderRadius.circular(100.r),
                    border: Border.all(
                      color: isUnlockedPreview
                          ? palette.accentBorder
                          : palette.warningColor.withValues(alpha: 0.45),
                      width: 1.w,
                    ),
                  ),
                  child: Text(
                    isUnlockedPreview
                        ? s.analyticsDemoUnlocked
                        : s.analyticsDemoLocked,
                    style: AppTextStyles.font12SemiBold.copyWith(
                      fontSize: 11.sp,
                      color: isUnlockedPreview
                          ? palette.accentLight
                          : palette.warningColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ),
              6.w.pw,
            ],
            Tooltip(
              message: s.analyticsInfoTooltip,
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
