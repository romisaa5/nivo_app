import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Clean themed placeholder view for secondary shell tabs not yet built.
class ShellTabPlaceholder extends StatelessWidget {
  const ShellTabPlaceholder({
    super.key,
    required this.tabLabel,
  });

  final String tabLabel;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: NvioCard(
            style: NvioCardStyle.heroGradient,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                NevoMascotBubble(
                  message: s.shellTabComingSoonSubtitle(tabLabel),
                ),
                16.h.ph,
                Text(
                  s.shellTabComingSoon,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.font16Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
