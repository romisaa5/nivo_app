import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Conditional empathetic banner offering to trim today's plan down to
/// priorities when stress >= 4 & energy <= 2.
class LightenPlanBanner extends StatelessWidget {
  const LightenPlanBanner({
    super.key,
    required this.isVisible,
    required this.onLightenTap,
    required this.onDismissTap,
  });

  final bool isVisible;
  final VoidCallback onLightenTap;
  final VoidCallback onDismissTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final bannerCard = NvioCard(
      style: NvioCardStyle.heroGradient,
      borderColor: palette.accentBorder,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          NevoMascotBubble(
            message: s.plannerLightenBubble,
            mascotSize: 72,
          ),
          14.h.ph,
          Row(
            children: [
              Expanded(
                child: BouncyTap(
                  onTap: onLightenTap,
                  child: Container(
                    height: 40.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: palette.accentPrimary,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Text(
                      s.plannerLightenAcceptButton,
                      style: AppTextStyles.font13Regular.copyWith(
                        fontWeight: FontWeight.w700,
                        color: palette.onAccent,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                ),
              ),
              8.w.pw,
              BouncyTap(
                onTap: onDismissTap,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 9.h,
                  ),
                  child: Text(
                    s.plannerLightenDismissButton,
                    style: AppTextStyles.font12SemiBold.copyWith(
                      color: palette.mutedColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    return AnimatedSize(
      duration:
          disableAnimations ? Duration.zero : const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      alignment: AlignmentDirectional.topCenter,
      child: isVisible
          ? Padding(
              padding: EdgeInsetsDirectional.only(bottom: 14.h),
              child: disableAnimations
                  ? bannerCard
                  : bannerCard.animate().fadeIn(duration: 280.ms).slideY(
                        begin: -0.06,
                        end: 0,
                        curve: Curves.easeOutBack,
                      ),
            )
          : const SizedBox.shrink(),
    );
  }
}
