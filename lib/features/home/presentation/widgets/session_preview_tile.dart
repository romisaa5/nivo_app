import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/home/data/models/study_session_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Individual recent study session preview tile with directional status border.
class SessionPreviewTile extends StatelessWidget {
  const SessionPreviewTile({
    super.key,
    required this.session,
    required this.onDetailsTap,
  });

  final StudySessionModel session;
  final VoidCallback onDetailsTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final stripeColor = switch (session.outcomeVariant) {
      NvioChipVariant.ok => palette.successColor,
      NvioChipVariant.warning => palette.warningColor,
      NvioChipVariant.error => palette.errorColor,
      _ => palette.mutedColor,
    };

    return Container(
      decoration: BoxDecoration(
        color: palette.elevatedSurface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: palette.elevatedBorder, width: 1.w),
      ),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadiusDirectional.only(
            topStart: Radius.circular(14.r),
            bottomStart: Radius.circular(14.r),
            topEnd: Radius.circular(14.r),
            bottomEnd: Radius.circular(14.r),
          ),
          border: BorderDirectional(
            start: BorderSide(color: stripeColor, width: 4.w),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    session.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.font14Bold.copyWith(
                      color: palette.titleColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
                8.w.pw,
                BouncyTap(
                  onTap: onDetailsTap,
                  child: Text(
                    s.homeSessionDetailsButton,
                    style: AppTextStyles.font12SemiBold.copyWith(
                      color: palette.accentLight,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ],
            ),
            4.h.ph,
            Text(
              '${session.dateLabel} • ${session.actualDurationLabel}',
              style: AppTextStyles.font12Regular.copyWith(
                color: palette.mutedColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            10.h.ph,
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: [
                NvioChip(
                  label: session.outcomeLabel,
                  variant: session.outcomeVariant,
                ),
                NvioChip(
                  label: s.homeFocusRatio('${session.focusScore}'),
                ),
                if (session.isMock)
                  NvioChip(label: s.homeSessionMockChip),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
