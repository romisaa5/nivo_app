import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/nevo_chat/data/models/nlu_proposal_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Quick-resolver chips rendered inside [NluProposalCard] whenever date,
/// AM/PM, target task, or priority replacement details need user input.
class NluMissingInfoChips extends StatelessWidget {
  const NluMissingInfoChips({
    super.key,
    required this.proposal,
    required this.onPickDate,
    required this.onPickAmPm,
    required this.onPickTask,
    required this.onPickReplacePriority,
  });

  final NluProposalModel proposal;
  final void Function(String label, DateTime? date) onPickDate;
  final ValueChanged<bool> onPickAmPm;
  final ValueChanged<String> onPickTask;
  final ValueChanged<String> onPickReplacePriority;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final now = DateTime.now();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (proposal.needsDateResolution) ...[
          _SectionTitle(text: s.nevoMissingDateLabel),
          6.h.ph,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              _QuickResolveChip(
                label: s.nevoDateToday,
                onTap: () => onPickDate(s.nevoDateToday, now),
              ),
              _QuickResolveChip(
                label: s.nevoDateTomorrow,
                onTap: () => onPickDate(
                  s.nevoDateTomorrow,
                  now.add(const Duration(days: 1)),
                ),
              ),
              _QuickResolveChip(
                label: s.nevoDateUnscheduled,
                onTap: () => onPickDate(s.nevoDateUnscheduled, null),
              ),
            ],
          ),
          10.h.ph,
        ],
        if (proposal.needsAmPmResolution) ...[
          _SectionTitle(text: s.nevoMissingAmPmLabel),
          6.h.ph,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              _QuickResolveChip(
                label: s.nevoTimeAm,
                onTap: () => onPickAmPm(false),
              ),
              _QuickResolveChip(
                label: s.nevoTimePm,
                onTap: () => onPickAmPm(true),
              ),
            ],
          ),
          10.h.ph,
        ],
        if (proposal.ambiguousTaskOptions.isNotEmpty &&
            proposal.targetActivity.isEmpty) ...[
          _SectionTitle(text: s.nevoMissingTaskLabel),
          6.h.ph,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              for (final task in proposal.ambiguousTaskOptions)
                _QuickResolveChip(
                  label: task,
                  onTap: () => onPickTask(task),
                ),
            ],
          ),
          10.h.ph,
        ],
        if (proposal.type == NluProposalType.parea &&
            proposal.priorityReplaceOptions.isNotEmpty) ...[
          _SectionTitle(text: s.nevoReplacePriorityLabel),
          6.h.ph,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              for (final option in proposal.priorityReplaceOptions)
                _QuickResolveChip(
                  label: option,
                  isSelected: proposal.replacePriority == option,
                  onTap: () => onPickReplacePriority(option),
                ),
            ],
          ),
          10.h.ph,
        ],
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Text(
      text,
      style: AppTextStyles.font12SemiBold.copyWith(
        color: palette.warningColor,
        letterSpacing: isRtl ? 0 : null,
      ),
    );
  }
}

class _QuickResolveChip extends StatelessWidget {
  const _QuickResolveChip({
    required this.label,
    required this.onTap,
    this.isSelected = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: isSelected ? palette.accentSoftFill : palette.elevatedSurface,
          borderRadius: BorderRadius.circular(100.r),
          border: Border.all(
            color: isSelected ? palette.accentBorder : palette.elevatedBorder,
            width: 1.w,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.font12SemiBold.copyWith(
            color: isSelected ? palette.accentLight : palette.titleColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ),
    );
  }
}
