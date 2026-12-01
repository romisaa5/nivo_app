import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/animated_progress_ring.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';
import 'package:nivo/features/focus_sessions/presentation/widgets/active_timer_ring.dart';
import 'package:nivo/generated/l10n.dart';

/// Top hero banner on [SessionSummaryView] showing session metadata, chips,
/// and the Hero completion ring.
class SummaryHeroBanner extends StatelessWidget {
  const SummaryHeroBanner({
    super.key,
    required this.record,
  });

  final FocusSessionRecord record;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final locale = Localizations.localeOf(context).languageCode;
    final dateText =
        DateFormat('d MMM • h:mm a', locale).format(record.createdAt);

    final ringColor = switch (record.statusVariant) {
      NvioChipVariant.ok => palette.successColor,
      NvioChipVariant.warning => palette.warningColor,
      NvioChipVariant.error => palette.errorColor,
      _ => palette.mutedColor,
    };

    return NvioCard(
      style: NvioCardStyle.heroGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Hero(
                tag: focusHeroRingTag,
                child: Material(
                  type: MaterialType.transparency,
                  child: AnimatedProgressRing(
                    score: record.completionPercent,
                    ringColor: ringColor,
                    size: 88,
                  ),
                ),
              ),
              14.w.pw,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.focusSummaryTitle,
                      style: AppTextStyles.font12SemiBold.copyWith(
                        color: palette.accentLight,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                    4.h.ph,
                    Text(
                      record.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.font18Bold.copyWith(
                        color: palette.titleColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          14.h.ph,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              NvioChip(label: record.taskType.label(s)),
              NvioChip(label: dateText),
              NvioChip(
                label: record.statusLabel(s),
                variant: record.statusVariant,
              ),
              if (record.isMock) NvioChip(label: s.homeSessionMockChip),
            ],
          ),
        ],
      ),
    );
  }
}
