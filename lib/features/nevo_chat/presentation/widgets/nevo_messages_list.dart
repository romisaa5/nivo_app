import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_cubit.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_message.dart';
import 'package:nivo/features/nevo_chat/data/models/nlu_proposal_model.dart';
import 'package:nivo/features/nevo_chat/presentation/cubit/nevo_chat_cubit.dart';
import 'package:nivo/features/nevo_chat/presentation/cubit/nevo_chat_state.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nevo_empty_state.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nevo_message_bubble.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nevo_typing_indicator.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/user_message_bubble.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_cubit.dart';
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

  LifeAreaId? _resolveAreaId(String rawLabel, S s) {
    final lower = rawLabel.trim().toLowerCase();
    for (final id in LifeAreaId.values) {
      if (id.name == lower || id.title(s).toLowerCase() == lower) return id;
    }
    if (lower.contains('نفس') || lower.contains('well') || lower.contains('mental')) {
      return LifeAreaId.well;
    }
    if (lower.contains('وعي') || lower.contains('mind')) return LifeAreaId.mind;
    if (lower.contains('عاد') || lower.contains('انضباط') || lower.contains('hab')) {
      return LifeAreaId.hab;
    }
    if (lower.contains('تعل') || lower.contains('مذاكر') || lower.contains('learn')) {
      return LifeAreaId.learn;
    }
    if (lower.contains('علاق') || lower.contains('تواصل') || lower.contains('rel')) {
      return LifeAreaId.rel;
    }
    if (lower.contains('رياض') || lower.contains('بدن') || lower.contains('fit') || lower.contains('phys')) {
      return LifeAreaId.fit;
    }
    if (lower.contains('روح') || lower.contains('spi')) return LifeAreaId.spi;
    return null;
  }

  void _applyProposalToFirestore(
    BuildContext context,
    NluProposalModel proposal,
    S s,
  ) {
    final planner = context.read<PlannerCubit>();
    final growth = context.read<GrowthCubit>();

    switch (proposal.type) {
      case NluProposalType.add:
        planner.addTask(
          title: proposal.activityTitle,
          durationMinutes: proposal.durationMinutes,
          scheduledDate: proposal.selectedDate ?? DateTime.now(),
          startTime: proposal.startTime,
          endTime: proposal.endTime,
          isImportant: proposal.isImportant,
        );
      case NluProposalType.move:
        planner.moveTaskSchedule(
          proposal.targetActivity,
          date: proposal.selectedDate,
          startTime: proposal.startTime,
          endTime: proposal.endTime,
        );
      case NluProposalType.del:
        planner.deleteTaskByTitleOrId(proposal.targetActivity);
      case NluProposalType.prio:
        planner.markTaskImportant(proposal.targetActivity, isImportant: true);
      case NluProposalType.light:
        planner.lightenPlan(growth.state.priorityAreas);
      case NluProposalType.org:
        planner.reorderTodayPrioritiesFirst(growth.state.priorityAreas);
      case NluProposalType.parea:
        final areaId = _resolveAreaId(proposal.areaName, s) ?? LifeAreaId.fit;
        final replaceId = proposal.replacePriority != null
            ? _resolveAreaId(proposal.replacePriority!, s)
            : null;
        growth.applyPriorityUpdate(areaId: areaId, replaceId: replaceId);
    }
  }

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
                  final proposal = state.messages[i].proposal;
                  if (proposal != null) {
                    _applyProposalToFirestore(context, proposal, s);
                  }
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
