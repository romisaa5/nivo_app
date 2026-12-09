import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_cubit.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/features/library/presentation/cubit/library_cubit.dart';
import 'package:nivo/features/main_shell/presentation/cubit/main_shell_cubit.dart';
import 'package:nivo/features/nevo_chat/data/models/nevo_chat_message.dart';
import 'package:nivo/features/nevo_chat/presentation/cubit/nevo_chat_cubit.dart';
import 'package:nivo/features/nevo_chat/presentation/cubit/nevo_chat_state.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nevo_chat_header.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nevo_chat_input_bar.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nevo_info_sheet.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nevo_messages_list.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nevo_mode_sheet.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_cubit.dart';
import 'package:nivo/generated/l10n.dart';

/// Nevo Companion Chat tab with a minimal top header, spacious open-canvas
/// message list, and a single floating rounded input pill.
class NevoChatView extends StatefulWidget {
  const NevoChatView({super.key, required this.onOpenTab});

  final ValueChanged<int> onOpenTab;

  @override
  State<NevoChatView> createState() => _NevoChatViewState();
}

class _NevoChatViewState extends State<NevoChatView> {
  final _inputController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    });
  }

  void _sendPrompt(String text) {
    final s = S.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final todayTasks = context.read<PlannerCubit>().state.todayTasks;
    final priorities = context
        .read<GrowthCubit>()
        .state
        .priorityAreas
        .map((id) => id.title(s))
        .toList();
    context.read<NevoChatCubit>().sendMessage(
      text,
      isArabic: isArabic,
      todayTasks: todayTasks,
      currentPriorityTitles: priorities,
    );
  }

  void _sendInput() {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;
    _inputController.clear();
    _sendPrompt(text);
  }

  void _handlePrimaryAction(NevoMessageActionType action, S s) {
    switch (action) {
      case NevoMessageActionType.addToPlan:
        widget.onOpenTab(MainShellCubit.plannerIndex);
      case NevoMessageActionType.choosePriorities:
        widget.onOpenTab(MainShellCubit.growthIndex);
      case NevoMessageActionType.saveLibrary:
        final libCubit = context.read<LibraryCubit>();
        final alreadySaved = libCubit.state.items.any(
          (i) => i.title.toLowerCase().contains('atomic habits'),
        );
        if (!alreadySaved) {
          libCubit.addResource(
            title: 'Atomic Habits',
            type: ResourceType.book,
            areaId: LifeAreaId.hab,
            note: s.libraryTypeBook,
          );
        }
        AppSnackBar.showSuccess(context, s.nevoSavedLibrarySnackbar);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final priorities = context
        .watch<GrowthCubit>()
        .state
        .priorityAreas
        .map((id) => id.title(s))
        .toList();

    return BlocConsumer<NevoChatCubit, NevoChatState>(
      listenWhen: (prev, curr) =>
          prev.messages.length != curr.messages.length ||
          prev.isTyping != curr.isTyping,
      listener: (_, _) => _scrollToBottom(),
      builder: (context, state) {
        final cubit = context.read<NevoChatCubit>();

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 10.h, 16.w, 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  NevoChatHeader(
                    mode: state.mode,
                    hasMessages: !state.isEmpty,
                    onModeTap: () => NevoModeSheet.show(
                      context,
                      currentMode: state.mode,
                      onSelect: cubit.selectMode,
                    ),
                    onResetTap: cubit.resetChat,
                    onInfoTap: () => NevoInfoSheet.show(
                      context,
                      activePriorities: priorities,
                    ),
                  ),
                  8.h.ph,
                  Expanded(
                    child: NevoMessagesList(
                      scrollController: _scrollController,
                      state: state,
                      onPromptTap: _sendPrompt,
                      onPrimaryAction: (a) => _handlePrimaryAction(a, s),
                    ),
                  ),
                  10.h.ph,
                  NevoChatInputBar(
                    controller: _inputController,
                    isTyping: state.isTyping,
                    onSend: _sendInput,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
