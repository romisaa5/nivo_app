import 'package:nivo/features/nevo_chat/data/models/nevo_chat_message.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_mode.dart';

/// Immutable UI state for [NevoChatView].
class NevoChatState {
  const NevoChatState({
    this.messages = const [],
    this.mode = NevoChatMode.auto,
    this.isModeExpanded = false,
    this.isTyping = false,
  });

  final List<NevoChatMessage> messages;
  final NevoChatMode mode;
  final bool isModeExpanded;
  final bool isTyping;

  bool get isEmpty => messages.isEmpty;

  NevoChatState copyWith({
    List<NevoChatMessage>? messages,
    NevoChatMode? mode,
    bool? isModeExpanded,
    bool? isTyping,
  }) {
    return NevoChatState(
      messages: messages ?? this.messages,
      mode: mode ?? this.mode,
      isModeExpanded: isModeExpanded ?? this.isModeExpanded,
      isTyping: isTyping ?? this.isTyping,
    );
  }
}
