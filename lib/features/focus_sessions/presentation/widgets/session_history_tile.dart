import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';
import 'package:nivo/generated/l10n.dart';

/// Session history card with directional status border, chips, and details
/// button.
class SessionHistoryTile extends StatelessWidget {
  const SessionHistoryTile({
    super.key,
    required this.record,
    required this.onDetailsTap,
  });

  final FocusSessionRecord record;
  final VoidCallback onDetailsTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final locale = Localizations.localeOf(context).languageCode;
    final dateText =
        DateFormat('d MMM • h:mm a', locale).format(record.createdAt);

    final stripeColor = switch (record.statusVariant) {
      NvioChipVariant.ok => palette.successColor,
      NvioChipVariant.warning => palette.warningColor,
      NvioChipVariant.error => palette.errorColor,
      _ => palette.mutedColor,
    };

    return Container(
      decoration: BoxDecoration(
        color: palette.cardBackground,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: palette.cardBorder, width: 1.w),
      ),
      child: Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadiusDirectional.circular(18.r),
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
                    record.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.font16Bold.copyWith(
                      color: palette.titleColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
                8.w.pw,
                BouncyTap(
                  onTap: onDetailsTap,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: palette.elevatedSurface,
                      borderRadius: BorderRadius.circular(100.r),
                      border: Border.all(
                        color: palette.elevatedBorder,
                        width: 1.w,
                      ),
                    ),
                    child: Text(
                      s.homeSessionDetailsButton,
                      style: AppTextStyles.font12SemiBold.copyWith(
                        color: palette.accentLight,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            4.h.ph,
            Text(
              '$dateText • ${record.formatDuration(s, record.actualSeconds)}',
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
                  label: record.statusLabel(s),
                  variant: record.statusVariant,
                ),
                if (record.focusRating != null)
                  NvioChip(
                    label: s.homeFocusRatio('${record.focusRating}'),
                  ),
                if (record.isMock) NvioChip(label: s.homeSessionMockChip),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
