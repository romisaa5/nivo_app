import 'package:flutter/material.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/generated/l10n.dart';

enum NluProposalType { add, move, del, prio, parea, light, org }

enum NluProposalStatus { pending, executed, cancelled }

extension NluProposalTypeLabel on NluProposalType {
  String title(S s) => switch (this) {
        NluProposalType.add => s.nevoProposalAddTitle,
        NluProposalType.move => s.nevoProposalMoveTitle,
        NluProposalType.del => s.nevoProposalDelTitle,
        NluProposalType.prio => s.nevoProposalPrioTitle,
        NluProposalType.parea => s.nevoProposalAreaTitle,
        NluProposalType.light => s.nevoProposalLightTitle,
        NluProposalType.org => s.nevoProposalOrgTitle,
      };
}

extension NluProposalStatusX on NluProposalStatus {
  String label(S s) => switch (this) {
        NluProposalStatus.pending => s.nevoStatusPending,
        NluProposalStatus.executed => s.nevoStatusExecuted,
        NluProposalStatus.cancelled => s.nevoStatusCancelled,
      };

  NvioChipVariant get chipVariant => switch (this) {
        NluProposalStatus.pending => NvioChipVariant.warning,
        NluProposalStatus.executed => NvioChipVariant.ok,
        NluProposalStatus.cancelled => NvioChipVariant.neutral,
      };
}

/// Interactive rule-based NLU proposal card model embedded in Nevo replies.
class NluProposalModel {
  const NluProposalModel({
    required this.id,
    required this.type,
    this.status = NluProposalStatus.pending,
    this.activityTitle = '',
    this.dateLabel = '',
    this.selectedDate,
    this.startTime,
    this.endTime,
    this.durationMinutes = 60,
    this.isImportant = false,
    this.targetActivity = '',
    this.areaName = '',
    this.currentPriorities = const [],
    this.replacePriority,
    this.priorityReplaceOptions = const [],
    this.postponeTasks = const [],
    this.orderedTasks = const [],
    this.assumptionsNote,
    this.warningText,
    this.needsDateResolution = false,
    this.needsAmPmResolution = false,
    this.ambiguousTaskOptions = const [],
  });

  final String id;
  final NluProposalType type;
  final NluProposalStatus status;

  // Add / Move fields
  final String activityTitle;
  final String dateLabel;
  final DateTime? selectedDate;
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final int durationMinutes;
  final bool isImportant;

  // Del / Prio / Parea / Light / Org fields
  final String targetActivity;
  final String areaName;
  final List<String> currentPriorities;
  final String? replacePriority;
  final List<String> priorityReplaceOptions;
  final List<String> postponeTasks;
  final List<String> orderedTasks;

  // Helpers & conflict / missing-info states
  final String? assumptionsNote;
  final String? warningText;
  final bool needsDateResolution;
  final bool needsAmPmResolution;
  final List<String> ambiguousTaskOptions;

  bool get isPending => status == NluProposalStatus.pending;

  bool get hasMissingRequiredInfo {
    if (needsDateResolution || needsAmPmResolution) return true;
    if (ambiguousTaskOptions.isNotEmpty && targetActivity.isEmpty) return true;
    if (type == NluProposalType.parea &&
        priorityReplaceOptions.isNotEmpty &&
        replacePriority == null) {
      return true;
    }
    if (type == NluProposalType.add && activityTitle.trim().isEmpty) {
      return true;
    }
    return false;
  }

  static const _sentinel = Object();

  NluProposalModel copyWith({
    NluProposalStatus? status,
    String? activityTitle,
    String? dateLabel,
    Object? selectedDate = _sentinel,
    Object? startTime = _sentinel,
    Object? endTime = _sentinel,
    int? durationMinutes,
    bool? isImportant,
    String? targetActivity,
    Object? replacePriority = _sentinel,
    Object? warningText = _sentinel,
    bool? needsDateResolution,
    bool? needsAmPmResolution,
    List<String>? ambiguousTaskOptions,
  }) {
    return NluProposalModel(
      id: id,
      type: type,
      status: status ?? this.status,
      activityTitle: activityTitle ?? this.activityTitle,
      dateLabel: dateLabel ?? this.dateLabel,
      selectedDate: identical(selectedDate, _sentinel)
          ? this.selectedDate
          : selectedDate as DateTime?,
      startTime: identical(startTime, _sentinel)
          ? this.startTime
          : startTime as TimeOfDay?,
      endTime:
          identical(endTime, _sentinel) ? this.endTime : endTime as TimeOfDay?,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      isImportant: isImportant ?? this.isImportant,
      targetActivity: targetActivity ?? this.targetActivity,
      areaName: areaName,
      currentPriorities: currentPriorities,
      replacePriority: identical(replacePriority, _sentinel)
          ? this.replacePriority
          : replacePriority as String?,
      priorityReplaceOptions: priorityReplaceOptions,
      postponeTasks: postponeTasks,
      orderedTasks: orderedTasks,
      assumptionsNote: assumptionsNote,
      warningText: identical(warningText, _sentinel)
          ? this.warningText
          : warningText as String?,
      needsDateResolution: needsDateResolution ?? this.needsDateResolution,
      needsAmPmResolution: needsAmPmResolution ?? this.needsAmPmResolution,
      ambiguousTaskOptions: ambiguousTaskOptions ?? this.ambiguousTaskOptions,
    );
  }
}
