import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/utils/app_images.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_message.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_mode.dart';
import 'package:nivo/features/nevo_chat/data/models/nlu_proposal_model.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nlu_proposal_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Soft borderless Nevo chat bubble with 32w robot avatar, spring pop-in,
/// optional compact [NluProposalCard], primary actions, and mode-switch chips.
class NevoMessageBubble extends StatelessWidget {
  const NevoMessageBubble({
    super.key,
    required this.message,
    this.onUpdateProposal,
    this.onPickDateChip,
    this.onPickAmPmChip,
    this.onExecuteProposal,
    this.onCancelProposal,
    this.onPrimaryAction,
    this.onModeSwitch,
  });

  final NevoChatMessage message;
  final ValueChanged<NluProposalModel Function(NluProposalModel)>?
      onUpdateProposal;
  final void Function(String label, DateTime? date)? onPickDateChip;
  final ValueChanged<bool>? onPickAmPmChip;
  final VoidCallback? onExecuteProposal;
  final VoidCallback? onCancelProposal;
  final ValueChanged<NevoMessageActionType>? onPrimaryAction;
  final ValueChanged<NevoChatMode>? onModeSwitch;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final proposal = message.proposal;

    final row = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32.w,
          height: 32.w,
          padding: EdgeInsets.all(3.w),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: palette.cardBackground,
          ),
          child: Image.asset(AppImages.nivoMascot, fit: BoxFit.contain),
        ),
        10.w.pw,
        Expanded(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * 0.88,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 15.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      color: palette.cardBackground,
                      borderRadius: BorderRadiusDirectional.only(
                        topStart: Radius.circular(6.r),
                        topEnd: Radius.circular(20.r),
                        bottomStart: Radius.circular(20.r),
                        bottomEnd: Radius.circular(20.r),
                      ),
                    ),
                    child: Text(
                      message.text,
                      textAlign: TextAlign.start,
                      style: AppTextStyles.font14Regular.copyWith(
                        color: palette.titleColor,
                        height: 1.52,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ),
                ),
                if (proposal != null && onUpdateProposal != null) ...[
                  10.h.ph,
                  NluProposalCard(
                    proposal: proposal,
                    onUpdate: onUpdateProposal!,
                    onPickDateChip: onPickDateChip ?? (_, _) {},
                    onPickAmPmChip: onPickAmPmChip ?? (_) {},
                    onExecute: onExecuteProposal ?? () {},
                    onCancel: onCancelProposal ?? () {},
                  ),
                ],
                if (message.primaryActions.isNotEmpty) ...[
                  10.h.ph,
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: [
                      for (final action in message.primaryActions)
                        BouncyTap(
                          onTap: () => onPrimaryAction?.call(action),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 8.h,
                            ),
                            decoration: BoxDecoration(
                              color: palette.accentPrimary,
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: Text(
                              action.label(s),
                              style: AppTextStyles.font12Bold.copyWith(
                                color: palette.onAccent,
                                letterSpacing: isRtl ? 0 : null,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
                if (message.modeSwitchOptions.isNotEmpty) ...[
                  8.h.ph,
                  Wrap(
                    spacing: 6.w,
                    runSpacing: 6.h,
                    children: [
                      for (final mode in message.modeSwitchOptions)
                        BouncyTap(
                          onTap: () => onModeSwitch?.call(mode),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: palette.elevatedSurface,
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: Text(
                              mode.label(s),
                              style: AppTextStyles.font12Regular.copyWith(
                                color: palette.mutedColor,
                                letterSpacing: isRtl ? 0 : null,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );

    if (disableAnimations) return row;
    return row
        .animate()
        .fadeIn(duration: 240.ms)
        .slideX(
          begin: isRtl ? 0.10 : -0.10,
          end: 0,
          duration: 320.ms,
          curve: Curves.easeOutBack,
        )
        .scale(
          begin: const Offset(0.94, 0.94),
          end: const Offset(1, 1),
          duration: 320.ms,
          curve: Curves.easeOutBack,
        );
  }
}
