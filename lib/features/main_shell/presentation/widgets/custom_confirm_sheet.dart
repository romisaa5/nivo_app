import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/common/widgets/custom_button.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';

/// Reusable draggable-style modal confirmation bottom sheet with handle bar,
/// title, description, springy entrance, and action buttons.
class CustomConfirmSheet extends StatelessWidget {
  const CustomConfirmSheet({
    super.key,
    required this.title,
    required this.description,
    required this.confirmLabel,
    required this.cancelLabel,
    this.isDestructive = false,
  });

  final String title;
  final String description;
  final String confirmLabel;
  final String cancelLabel;
  final bool isDestructive;

  /// Presents [CustomConfirmSheet] with a smooth slide-up + fade backdrop.
  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String description,
    required String confirmLabel,
    required String cancelLabel,
    bool isDestructive = false,
  }) async {
    final palette = NvioPalette.of(context);
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: palette.cardBackground.withValues(alpha: 0),
      barrierColor: palette.sheetBackdrop,
      builder: (_) => CustomConfirmSheet(
        title: title,
        description: description,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        isDestructive: isDestructive,
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final sheet = SafeArea(
      top: false,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
        decoration: BoxDecoration(
          color: palette.cardBackground,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          border: Border(
            top: BorderSide(color: palette.cardBorder, width: 1.w),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: palette.sheetHandle,
                  borderRadius: BorderRadius.circular(100.r),
                ),
              ),
            ),
            20.h.ph,
            Text(
              title,
              textAlign: TextAlign.start,
              style: AppTextStyles.font18Bold.copyWith(
                color: palette.titleColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            8.h.ph,
            Text(
              description,
              textAlign: TextAlign.start,
              style: AppTextStyles.font14Regular.copyWith(
                color: palette.mutedColor,
                height: 1.5,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            22.h.ph,
            Row(
              children: [
                Expanded(
                  child: BouncyTap(
                    onTap: () => Navigator.of(context).pop(false),
                    child: CustomButton(
                      text: cancelLabel,
                      hight: 46.h,
                      border: 24.r,
                      color: palette.elevatedSurface,
                      borderColor: palette.elevatedBorder,
                      textcolor: palette.bodyColor,
                      style: AppTextStyles.font14SemiBold.copyWith(
                        color: palette.bodyColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                ),
                12.w.pw,
                Expanded(
                  child: BouncyTap(
                    onTap: () => Navigator.of(context).pop(true),
                    child: CustomButton(
                      text: confirmLabel,
                      hight: 46.h,
                      border: 24.r,
                      isborder: false,
                      color: isDestructive
                          ? palette.errorColor
                          : palette.accentPrimary,
                      textcolor: palette.onAccent,
                      style: AppTextStyles.font14Bold.copyWith(
                        color: palette.onAccent,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (disableAnimations) return sheet;
    return sheet
        .animate()
        .fadeIn(duration: 220.ms)
        .slideY(begin: 0.14, end: 0, duration: 360.ms, curve: Curves.easeOutBack);
  }
}
