import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/generated/l10n.dart';

/// Modal bottom sheet explaining how Analytics computes local focus trends.
class AnalyticsMethodologySheet extends StatelessWidget {
  const AnalyticsMethodologySheet({super.key});

  static Future<void> show(BuildContext context) {
    final palette = NvioPalette.of(context);
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: palette.cardBackground,
      barrierColor: palette.sheetBackdrop,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => const AnalyticsMethodologySheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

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
                width: 40.w,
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
                Icon(
                  Icons.insights_rounded,
                  size: 20.sp,
                  color: palette.accentLight,
                ),
                8.w.pw,
                Expanded(
                  child: Text(
                    s.analyticsMethodTitle,
                    style: AppTextStyles.font18Bold.copyWith(
                      color: palette.titleColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ],
            ),
            12.h.ph,
            Container(
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                color: palette.elevatedSurface,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: palette.elevatedBorder, width: 1.w),
              ),
              child: Text(
                s.analyticsMethodBody,
                style: AppTextStyles.font13Regular.copyWith(
                  color: palette.bodyColor,
                  height: 1.65,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
