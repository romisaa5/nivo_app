import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/utils/app_images.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_mode.dart';
import 'package:nivo/generated/l10n.dart';

/// Minimal top header for Nevo Companion Chat featuring avatar, title,
/// clickable mode pill, conditional reset icon, and info button.
class NevoChatHeader extends StatelessWidget {
  const NevoChatHeader({
    super.key,
    required this.mode,
    required this.hasMessages,
    required this.onModeTap,
    required this.onResetTap,
    required this.onInfoTap,
  });

  final NevoChatMode mode;
  final bool hasMessages;
  final VoidCallback onModeTap;
  final VoidCallback onResetTap;
  final VoidCallback onInfoTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Row(
      children: [
        Container(
          width: 34.w,
          height: 34.w,
          padding: EdgeInsets.all(3.w),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: palette.cardBackground,
            border: Border.all(
              color: palette.accentBorder.withValues(alpha: 0.6),
              width: 1.w,
            ),
          ),
          child: Image.asset(AppImages.nivoMascot, fit: BoxFit.contain),
        ),
        10.w.pw,
        Expanded(
          child: Row(
            children: [
              Text(
                s.nevoTitle,
                style: AppTextStyles.font18Bold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
              10.w.pw,
              Flexible(
                child: BouncyTap(
                  onTap: onModeTap,
                  child: Container(
                    padding: EdgeInsetsDirectional.fromSTEB(12.w, 6.h, 8.w, 6.h),
                    decoration: BoxDecoration(
                      color: palette.cardBackground,
                      borderRadius: BorderRadius.circular(100.r),
                      border: Border.all(color: palette.cardBorder, width: 1.w),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            mode.label(s),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.font12SemiBold.copyWith(
                              color: palette.bodyColor,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                        ),
                        4.w.pw,
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16.sp,
                          color: palette.mutedColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        8.w.pw,
        AnimatedSwitcher(
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOutBack,
          transitionBuilder: (child, anim) => ScaleTransition(
            scale: anim,
            child: FadeTransition(opacity: anim, child: child),
          ),
          child: hasMessages
              ? Padding(
                  key: const ValueKey('reset_visible'),
                  padding: EdgeInsetsDirectional.only(end: 6.w),
                  child: _HeaderIconButton(
                    icon: Icons.refresh_rounded,
                    tooltip: s.nevoResetChatButton,
                    onTap: onResetTap,
                  ),
                )
              : const SizedBox.shrink(key: ValueKey('reset_hidden')),
        ),
        _HeaderIconButton(
          icon: Icons.info_outline_rounded,
          tooltip: s.nevoInfoSheetTitle,
          onTap: onInfoTap,
        ),
      ],
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);

    return Tooltip(
      message: tooltip,
      child: BouncyTap(
        onTap: onTap,
        child: Container(
          width: 34.w,
          height: 34.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: palette.cardBackground,
            border: Border.all(color: palette.cardBorder, width: 1.w),
          ),
          child: Icon(
            icon,
            size: 18.sp,
            color: palette.mutedColor,
          ),
        ),
      ),
    );
  }
}
