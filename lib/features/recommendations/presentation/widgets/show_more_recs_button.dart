import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/generated/l10n.dart';

/// Secondary button loading 3 additional matching recommendations smoothly.
class ShowMoreRecsButton extends StatelessWidget {
  const ShowMoreRecsButton({
    super.key,
    required this.remainingCount,
    required this.onTap,
  });

  final int remainingCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (remainingCount <= 0) return const SizedBox.shrink();

    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: Container(
        height: 42.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: palette.cardBackground,
          borderRadius: BorderRadius.circular(100.r),
          border: Border.all(color: palette.cardBorder, width: 1.w),
        ),
        child: Text(
          s.recsShowMoreButton(remainingCount),
          style: AppTextStyles.font13Regular.copyWith(
            fontWeight: FontWeight.w600,
            color: palette.accentLight,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ),
    );
  }
}
