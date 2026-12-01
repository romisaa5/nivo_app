import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';

enum NvioChipVariant { ok, warning, error, neutral, experimental }

/// Pill-shaped status or category chip styled with [NvioPalette].
class NvioChip extends StatelessWidget {
  const NvioChip({
    super.key,
    required this.label,
    this.variant = NvioChipVariant.neutral,
    this.icon,
    this.fontSize,
  });

  final String label;
  final NvioChipVariant variant;
  final IconData? icon;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final (Color textColor, Color bgColor, Color borderColor) = switch (variant) {
      NvioChipVariant.ok => (
          palette.successColor,
          palette.successSoftFill,
          palette.successColor.withValues(alpha: 0.45),
        ),
      NvioChipVariant.warning => (
          palette.warningColor,
          palette.warningSoftFill,
          palette.warningColor.withValues(alpha: 0.45),
        ),
      NvioChipVariant.error => (
          palette.errorColor,
          palette.errorSoftFill,
          palette.errorColor.withValues(alpha: 0.45),
        ),
      NvioChipVariant.experimental => (
          palette.accentLight,
          palette.accentSoftFill,
          palette.accentBorder,
        ),
      NvioChipVariant.neutral => (
          palette.mutedColor,
          palette.elevatedSurface,
          palette.elevatedBorder,
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(100.r),
        border: Border.all(color: borderColor, width: 1.w),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13.sp, color: textColor),
            5.w.pw,
          ],
          Text(
            label,
            style: AppTextStyles.font12SemiBold.copyWith(
              fontSize: fontSize ?? 11.5.sp,
              color: textColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ),
    );
  }
}
