import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_message.dart';
import 'package:nivo/features/nevo_chat/presentation/cubit/nevo_chat_cubit.dart';
import 'package:nivo/features/nevo_chat/presentation/cubit/nevo_chat_state.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nevo_empty_state.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nevo_message_bubble.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nevo_typing_indicator.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/user_message_bubble.dart';
import 'package:nivo/generated/l10n.dart';

/// Borderless scrollable chat body rendering either [NevoEmptyState] centered
/// in the open canvas or the message list directly on background.
class NevoMessagesList extends StatelessWidget {
  const NevoMessagesList({
    super.key,
    required this.scrollController,
    required this.state,
    required this.onPromptTap,
    required this.onPrimaryAction,
  });

  final ScrollController scrollController;
  final NevoChatState state;
  final ValueChanged<String> onPromptTap;
  final ValueChanged<NevoMessageActionType> onPrimaryAction;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<NevoChatCubit>();

    if (state.isEmpty) {
      return LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: NevoEmptyState(onPromptTap: onPromptTap),
            ),
          ),
        ),
      );
    }

    return SingleChildScrollView(
      controller: scrollController,
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < state.messages.length; i++) ...[
            if (state.messages[i].sender == NevoMessageSender.user)
              UserMessageBubble(
                key: ValueKey(state.messages[i].id),
                text: state.messages[i].text,
              )
            else
              NevoMessageBubble(
                key: ValueKey(state.messages[i].id),
                message: state.messages[i],
                onUpdateProposal: (updater) => cubit.updateProposal(
                  state.messages[i].id,
                  updater,
                ),
                onPickDateChip: (label, date) => cubit.resolveDateChip(
                  state.messages[i].id,
                  label,
                  date,
                ),
                onPickAmPmChip: (isPm) => cubit.resolveAmPmChip(
                  state.messages[i].id,
                  isPm: isPm,
                ),
                onExecuteProposal: () {
                  cubit.executeProposal(state.messages[i].id);
                  AppSnackBar.showSuccess(
                    context,
                    s.nevoExecutedSnackbar,
                  );
                },
                onCancelProposal: () =>
                    cubit.cancelProposal(state.messages[i].id),
                onPrimaryAction: onPrimaryAction,
                onModeSwitch: cubit.selectMode,
              ),
            if (i < state.messages.length - 1 || state.isTyping) 14.h.ph,
          ],
          if (state.isTyping) const NevoTypingIndicator(),
        ],
      ),
    );
  }
}
