import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_enums.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_state.dart';
import 'package:nivo/generated/l10n.dart';

/// Header card for Session Setup displaying title, subtitle, today's estimate
/// chip, and a reactive Nevo mascot speech bubble.
class SetupHeaderSection extends StatelessWidget {
  const SetupHeaderSection({
    super.key,
    required this.state,
  });

  final FocusSessionState state;

  String _resolveMessage(S s) {
    final trimmedGoal = state.goal.trim();
    if (trimmedGoal.isNotEmpty) {
      return s.focusSetupBubbleWithGoal(trimmedGoal);
    }
    if (state.stressLevel >= 4) {
      return s.focusSetupBubbleHighStress;
    }
    if (state.phoneLocation == PhoneLocation.nearby) {
      return s.focusSetupBubblePhoneNearby;
    }
    if (state.energyLevel >= 4 && state.durationMinutes >= 45) {
      return s.focusSetupBubbleReadyLong;
    }
    return s.focusSetupBubbleDefault;
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final score = state.todayEstimateScore;

    return NvioCard(
      style: NvioCardStyle.heroGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.focusSetupTitle,
                  style: AppTextStyles.font20Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              8.w.pw,
              score != null
                  ? NvioChip(
                      label: s.focusEstimateChip(score),
                      variant: NvioChipVariant.experimental,
                    )
                  : NvioChip(label: s.focusEstimateWithout),
            ],
          ),
          6.h.ph,
          Text(
            s.focusSetupSubtitle,
            style: AppTextStyles.font13Regular.copyWith(
              color: palette.mutedColor,
              height: 1.45,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          NevoMascotBubble(
            message: _resolveMessage(s),
            mascotSize: 80,
          ),
        ],
      ),
    );
  }
}
