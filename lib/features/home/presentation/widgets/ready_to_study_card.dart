import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Card inviting the user to launch a new focus study session.
class ReadyToStudyCard extends StatelessWidget {
  const ReadyToStudyCard({
    super.key,
    required this.onStartSession,
  });

  final VoidCallback onStartSession;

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
            s.homeReadyToStudyTitle,
            style: AppTextStyles.font18Bold.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          4.h.ph,
          Text(
            s.homeReadyToStudySubtitle,
            style: AppTextStyles.font13Regular.copyWith(
              color: palette.mutedColor,
              height: 1.45,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          14.h.ph,
          NevoMascotBubble(
            message: s.homeReadyToStudyBubble,
            mascotSize: 72,
          ),
          16.h.ph,
          BouncyTap(
            onTap: onStartSession,
            child: Container(
              height: 48.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: palette.accentPrimary,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Text(
                s.homeStartNewSessionButton,
                style: AppTextStyles.font14Bold.copyWith(
                  color: palette.onAccent,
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
