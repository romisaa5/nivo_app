import 'package:nivo/features/nevo_chat/data/models/nevo_chat_mode.dart';
import 'package:nivo/features/nevo_chat/data/models/nlu_proposal_model.dart';
import 'package:nivo/generated/l10n.dart';

enum NevoMessageSender { user, nevo }

enum NevoMessageActionType { addToPlan, choosePriorities, saveLibrary }

extension NevoMessageActionLabel on NevoMessageActionType {
  String label(S s) => switch (this) {
        NevoMessageActionType.addToPlan => s.nevoActionAddToPlan,
        NevoMessageActionType.choosePriorities => s.nevoActionChoosePriorities,
        NevoMessageActionType.saveLibrary => s.nevoActionSaveLibrary,
      };
}

/// Chat message item rendered in [NevoChatView].
class NevoChatMessage {
  const NevoChatMessage({
    required this.id,
    required this.sender,
    required this.text,
    this.proposal,
    this.primaryActions = const [],
    this.modeSwitchOptions = const [],
  });

  final String id;
  final NevoMessageSender sender;
  final String text;
  final NluProposalModel? proposal;
  final List<NevoMessageActionType> primaryActions;
  final List<NevoChatMode> modeSwitchOptions;

  NevoChatMessage copyWith({
    String? text,
    NluProposalModel? proposal,
  }) {
    return NevoChatMessage(
      id: id,
      sender: sender,
      text: text ?? this.text,
      proposal: proposal ?? this.proposal,
      primaryActions: primaryActions,
      modeSwitchOptions: modeSwitchOptions,
    );
  }
}
