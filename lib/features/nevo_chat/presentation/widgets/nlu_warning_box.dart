import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';

/// Dashed warning/conflict box inside [NluProposalCard] for past dates,
/// overlapping times, or overloaded schedules.
class NluWarningBox extends StatelessWidget {
  const NluWarningBox({
    super.key,
    required this.message,
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return NvioCard(
      style: NvioCardStyle.dashed,
      borderRadius: 12.r,
      borderColor: palette.warningColor.withValues(alpha: 0.55),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            size: 18.sp,
            color: palette.warningColor,
          ),
          8.w.pw,
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.font12Regular.copyWith(
                color: palette.bodyColor,
                height: 1.45,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
