import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/generated/l10n.dart';

/// Floating rounded-pill chat input with `maxLength: 300` and an integrated
/// circular Send button.
class NevoChatInputBar extends StatelessWidget {
  const NevoChatInputBar({
    super.key,
    required this.controller,
    required this.isTyping,
    required this.onSend,
  });

  final TextEditingController controller;
  final bool isTyping;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(16.w, 6.h, 6.w, 6.h),
      decoration: BoxDecoration(
        color: palette.cardBackground,
        borderRadius: BorderRadius.circular(28.r),
        border: Border.all(color: palette.cardBorder, width: 1.w),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: TextField(
                controller: controller,
                maxLength: 300,
                maxLines: 4,
                minLines: 1,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => isTyping ? null : onSend(),
                onTapOutside: (_) =>
                    FocusManager.instance.primaryFocus?.unfocus(),
                cursorColor: palette.accentLight,
                style: AppTextStyles.font14Regular.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  counterText: '',
                  hintText: s.nevoInputHint,
                  hintStyle: AppTextStyles.font13Regular.copyWith(
                    color: palette.mutedColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
            ),
          ),
          8.w.pw,
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, _) {
              final canSend = !isTyping && value.text.trim().isNotEmpty;
              return AnimatedOpacity(
                duration: disableAnimations
                    ? Duration.zero
                    : const Duration(milliseconds: 180),
                opacity: canSend ? 1.0 : 0.42,
                child: Tooltip(
                  message: s.nevoSendButton,
                  child: BouncyTap(
                    onTap: canSend ? onSend : null,
                    child: Container(
                      width: 40.w,
                      height: 40.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: palette.accentPrimary,
                      ),
                      child: Icon(
                        Icons.arrow_upward_rounded,
                        size: 20.sp,
                        color: palette.onAccent,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
