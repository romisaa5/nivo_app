import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/generated/l10n.dart';

/// Hero card displayed when a user stops a focus session early.
class AbandonedSessionCard extends StatelessWidget {
  const AbandonedSessionCard({
    super.key,
    required this.actualDurationLabel,
    required this.onLogAbandoned,
    required this.onDiscard,
  });

  final String actualDurationLabel;
  final VoidCallback onLogAbandoned;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return NvioCard(
      style: NvioCardStyle.heroGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.focusAbandonTitle,
                  style: AppTextStyles.font20Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              8.w.pw,
              NvioChip(
                label: s.focusAbandonDurationLabel(actualDurationLabel),
                variant: NvioChipVariant.warning,
              ),
            ],
          ),
          16.h.ph,
          NevoMascotBubble(
            message: s.focusAbandonBubble,
            mascotSize: 82,
          ),
          14.h.ph,
          Text(
            s.focusAbandonNote,
            style: AppTextStyles.font13Regular.copyWith(
              color: palette.bodyColor,
              height: 1.5,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          20.h.ph,
          BouncyTap(
            onTap: onLogAbandoned,
            child: Container(
              height: 48.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: palette.accentPrimary,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Text(
                s.focusLogAbandonedButton,
                style: AppTextStyles.font14Bold.copyWith(
                  color: palette.onAccent,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ),
          10.h.ph,
          BouncyTap(
            onTap: onDiscard,
            child: Container(
              height: 46.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: palette.elevatedSurface,
                borderRadius: BorderRadius.circular(100.r),
                border: Border.all(color: palette.elevatedBorder, width: 1.w),
              ),
              child: Text(
                s.focusDiscardSessionButton,
                style: AppTextStyles.font14SemiBold.copyWith(
                  color: palette.mutedColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
