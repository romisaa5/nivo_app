import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/condition_dot_row.dart';
import 'package:nivo/generated/l10n.dart';

/// Card summarizing pre-session conditions: Stress, Energy, optional
/// Difficulty dot rows, and Phone / Caffeine / Hunger info tiles.
class SessionConditionsCard extends StatelessWidget {
  const SessionConditionsCard({
    super.key,
    required this.record,
  });

  final FocusSessionRecord record;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.focusConditionsTitle,
            style: AppTextStyles.font18Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          ConditionDotRow(
            label: s.focusStressLabel,
            value: record.stressLevel,
            activeColor: palette.warningColor,
          ),
          10.h.ph,
          ConditionDotRow(
            label: s.focusEnergyLabel,
            value: record.energyLevel,
            activeColor: palette.successColor,
          ),
          if (record.difficultyRating != null) ...[
            10.h.ph,
            ConditionDotRow(
              label: s.focusDifficultyLabel,
              value: record.difficultyRating!,
              activeColor: palette.accentLight,
            ),
          ],
          14.h.ph,
          Row(
            children: [
              Expanded(
                child: _InfoBox(
                  label: s.focusPhoneLabel,
                  value: record.phoneLocation.label(s),
                ),
              ),
              8.w.pw,
              Expanded(
                child: _InfoBox(
                  label: s.focusCaffeineLabel,
                  value: record.caffeineStatus.label(s),
                ),
              ),
              8.w.pw,
              Expanded(
                child: _InfoBox(
                  label: s.focusHungerLabel,
                  value: record.hungerStatus.label(s),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  const _InfoBox({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: palette.elevatedSurface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: palette.elevatedBorder, width: 1.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.font12Regular.copyWith(
              fontSize: 11.sp,
              color: palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          3.h.ph,
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.font13Regular.copyWith(
              fontWeight: FontWeight.w700,
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ],
      ),
    );
  }
}
