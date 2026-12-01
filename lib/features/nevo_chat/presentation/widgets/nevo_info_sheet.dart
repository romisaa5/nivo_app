import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/generated/l10n.dart';

/// Bottom sheet showing Nevo's active priorities, mode scope, and disclaimer.
class NevoInfoSheet extends StatelessWidget {
  const NevoInfoSheet({
    super.key,
    required this.activePriorities,
  });

  final List<String> activePriorities;

  static Future<void> show(
    BuildContext context, {
    required List<String> activePriorities,
  }) {
    final palette = NvioPalette.of(context);
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: palette.cardBackground,
      barrierColor: palette.sheetBackdrop,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => NevoInfoSheet(activePriorities: activePriorities),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    final prioritiesLabel = activePriorities.join(isRtl ? '، ' : ', ');

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          20.w,
          12.h,
          20.w,
          20.h + bottomInset,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 38.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: palette.sheetHandle,
                  borderRadius: BorderRadius.circular(100.r),
                ),
              ),
            ),
            16.h.ph,
            Row(
              children: [
                Expanded(
                  child: Text(
                    s.nevoInfoSheetTitle,
                    style: AppTextStyles.font18Bold.copyWith(
                      color: palette.titleColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
                NvioChip(
                  label: s.nevoRuleBadge,
                  variant: NvioChipVariant.experimental,
                ),
              ],
            ),
            10.h.ph,
            Text(
              s.nevoSubtitle,
              style: AppTextStyles.font14Regular.copyWith(
                color: palette.bodyColor,
                height: 1.5,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            if (activePriorities.isNotEmpty) ...[
              14.h.ph,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: palette.accentSoftFill,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: palette.accentBorder.withValues(alpha: 0.45),
                    width: 1.w,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.stars_rounded,
                      size: 18.sp,
                      color: palette.accentLight,
                    ),
                    10.w.pw,
                    Expanded(
                      child: Text(
                        s.nevoActivePrioritiesPrefix(prioritiesLabel),
                        style: AppTextStyles.font13Regular.copyWith(
                          color: palette.titleColor,
                          height: 1.4,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            12.h.ph,
            Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: palette.elevatedSurface,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: palette.elevatedBorder, width: 1.w),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 18.sp,
                    color: palette.mutedColor,
                  ),
                  10.w.pw,
                  Expanded(
                    child: Text(
                      s.nevoDisclaimer,
                      style: AppTextStyles.font12Regular.copyWith(
                        color: palette.mutedColor,
                        height: 1.5,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
