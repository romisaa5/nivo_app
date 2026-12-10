import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/features/nevo_chat/data/mock_nevo_chat_data.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_message.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_mode.dart';
import 'package:nivo/features/nevo_chat/data/models/nlu_proposal_model.dart';
import 'package:nivo/features/nevo_chat/presentation/cubit/nevo_chat_state.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';

/// Cubit managing Nevo Companion Chat messages, mode switching, simulated
/// typing indicator, and inline NLU proposal updates/execution.
class NevoChatCubit extends Cubit<NevoChatState> {
  NevoChatCubit() : super(const NevoChatState());

  void toggleModeExpanded() {
    emit(state.copyWith(isModeExpanded: !state.isModeExpanded));
  }

  void selectMode(NevoChatMode mode) {
    emit(state.copyWith(mode: mode, isModeExpanded: false));
  }

  Future<void> sendMessage(
    String rawText, {
    required bool isArabic,
    List<PlannerItemModel> todayTasks = const [],
    List<String> currentPriorityTitles = const [],
  }) async {
    final trimmed = rawText.trim();
    if (trimmed.isEmpty || state.isTyping) return;

    final userMsg = NevoChatMessage(
      id: 'user_${DateTime.now().microsecondsSinceEpoch}',
      sender: NevoMessageSender.user,
      text: trimmed,
    );

    emit(
      state.copyWith(
        messages: [...state.messages, userMsg],
        isTyping: true,
      ),
    );

    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (isClosed) return;

    final reply = MockNevoChatData.buildReply(
      input: trimmed,
      mode: state.mode,
      isArabic: isArabic,
      todayTasks: todayTasks,
      currentPriorityTitles: currentPriorityTitles,
    );

    emit(
      state.copyWith(
        messages: [...state.messages, reply],
        isTyping: false,
      ),
    );
  }

  void updateProposal(
    String messageId,
    NluProposalModel Function(NluProposalModel current) updater,
  ) {
    final updatedMessages = state.messages.map((msg) {
      if (msg.id == messageId && msg.proposal != null) {
        return msg.copyWith(proposal: updater(msg.proposal!));
      }
      return msg;
    }).toList();
    emit(state.copyWith(messages: updatedMessages));
  }

  void executeProposal(String messageId) {
    updateProposal(
      messageId,
      (p) => p.copyWith(status: NluProposalStatus.executed),
    );
  }

  void cancelProposal(String messageId) {
    updateProposal(
      messageId,
      (p) => p.copyWith(status: NluProposalStatus.cancelled),
    );
  }

  void resolveDateChip(String messageId, String dateLabel, DateTime? date) {
    updateProposal(
      messageId,
      (p) => p.copyWith(
        dateLabel: dateLabel,
        selectedDate: date,
        needsDateResolution: false,
      ),
    );
  }

  void resolveAmPmChip(String messageId, {required bool isPm}) {
    updateProposal(messageId, (p) {
      TimeOfDay adjust(TimeOfDay? t, int fallbackHour) {
        final baseHour = (t?.hour ?? fallbackHour) % 12;
        return TimeOfDay(hour: isPm ? baseHour + 12 : baseHour, minute: t?.minute ?? 0);
      }

      return p.copyWith(
        startTime: adjust(p.startTime, 5),
        endTime: adjust(p.endTime, 7),
        needsAmPmResolution: false,
      );
    });
  }

  void resetChat() {
    emit(const NevoChatState());
  }
}
