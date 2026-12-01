import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/nevo_chat/data/models/nlu_proposal_model.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nlu_missing_info_chips.dart';
import 'package:nivo/features/nevo_chat/presentation/widgets/nlu_warning_box.dart';
import 'package:nivo/generated/l10n.dart';

/// Dashed interactive NLU proposal card morphing smoothly between editable
/// pending state and compact executed/cancelled summary.
class NluProposalCard extends StatefulWidget {
  const NluProposalCard({
    super.key,
    required this.proposal,
    required this.onUpdate,
    required this.onPickDateChip,
    required this.onPickAmPmChip,
    required this.onExecute,
    required this.onCancel,
  });

  final NluProposalModel proposal;
  final ValueChanged<NluProposalModel Function(NluProposalModel)> onUpdate;
  final void Function(String label, DateTime? date) onPickDateChip;
  final ValueChanged<bool> onPickAmPmChip;
  final VoidCallback onExecute;
  final VoidCallback onCancel;

  @override
  State<NluProposalCard> createState() => _NluProposalCardState();
}

class _NluProposalCardState extends State<NluProposalCard> {
  late final TextEditingController _titleController;
  late final TextEditingController _durationController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.proposal.activityTitle);
    _durationController =
        TextEditingController(text: '${widget.proposal.durationMinutes}');
  }

  @override
  void didUpdateWidget(covariant NluProposalCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.proposal.isPending && !widget.proposal.isPending) {
      _isEditing = false;
    }
    if (widget.proposal.activityTitle != _titleController.text) {
      _titleController.text = widget.proposal.activityTitle;
    }
    final durStr = '${widget.proposal.durationMinutes}';
    if (durStr != _durationController.text) {
      _durationController.text = durStr;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.proposal.selectedDate ?? now,
      firstDate: now.subtract(const Duration(days: 7)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked == null || !mounted) return;
    final locale = Localizations.localeOf(context).languageCode;
    final formatted = DateFormat('EEE, d MMM', locale).format(picked);
    widget.onUpdate(
      (p) => p.copyWith(
        selectedDate: picked,
        dateLabel: formatted,
        needsDateResolution: false,
      ),
    );
  }

  Future<void> _pickTime({required bool isStart}) async {
    final initial = isStart
        ? (widget.proposal.startTime ?? const TimeOfDay(hour: 17, minute: 0))
        : (widget.proposal.endTime ?? const TimeOfDay(hour: 19, minute: 0));
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked == null || !mounted) return;
    widget.onUpdate(
      (p) => isStart
          ? p.copyWith(startTime: picked, needsAmPmResolution: false)
          : p.copyWith(endTime: picked, needsAmPmResolution: false),
    );
  }

  String _formatTime(BuildContext context, TimeOfDay? time) {
    if (time == null) return '—';
    return time.format(context);
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final p = widget.proposal;

    final canEdit = p.isPending &&
        (p.type == NluProposalType.add || p.type == NluProposalType.move);

    return NvioCard(
      style: NvioCardStyle.dashed,
      borderRadius: 18.r,
      borderColor: p.isPending
          ? palette.accentBorder.withValues(alpha: 0.75)
          : palette.cardBorder,
      padding: EdgeInsets.all(14.w),
      child: AnimatedSize(
        duration: disableAnimations
            ? Duration.zero
            : const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        alignment: AlignmentDirectional.topCenter,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8.w,
                    runSpacing: 6.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        p.type.title(s),
                        style: AppTextStyles.font14Bold.copyWith(
                          color: palette.titleColor,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                      AnimatedSwitcher(
                        duration: disableAnimations
                            ? Duration.zero
                            : const Duration(milliseconds: 260),
                        switchInCurve: Curves.easeOutBack,
                        transitionBuilder: (child, anim) => ScaleTransition(
                          scale: anim,
                          child: FadeTransition(opacity: anim, child: child),
                        ),
                        child: NvioChip(
                          key: ValueKey<NluProposalStatus>(p.status),
                          label: p.status.label(s),
                          variant: p.status.chipVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (canEdit)
                  BouncyTap(
                    onTap: () => setState(() => _isEditing = !_isEditing),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 5.h,
                      ),
                      decoration: BoxDecoration(
                        color: palette.elevatedSurface,
                        borderRadius: BorderRadius.circular(100.r),
                        border: Border.all(
                          color: _isEditing
                              ? palette.accentBorder
                              : palette.elevatedBorder,
                          width: 1.w,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _isEditing
                                ? Icons.expand_less_rounded
                                : Icons.edit_outlined,
                            size: 14.sp,
                            color: _isEditing
                                ? palette.accentLight
                                : palette.mutedColor,
                          ),
                          4.w.pw,
                          Text(
                            _isEditing
                                ? s.nevoHideEditButton
                                : s.nevoEditProposalButton,
                            style: AppTextStyles.font12SemiBold.copyWith(
                              color: _isEditing
                                  ? palette.accentLight
                                  : palette.mutedColor,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            12.h.ph,
            _buildBody(context, palette, s, isRtl, p),
            if (p.assumptionsNote != null && p.isPending && _isEditing) ...[
              10.h.ph,
              Text(
                s.nevoAssumptionsPrefix(p.assumptionsNote!),
                style: AppTextStyles.font12Regular.copyWith(
                  color: palette.mutedColor,
                  height: 1.45,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ],
            if (p.warningText != null && p.isPending) ...[
              10.h.ph,
              NluWarningBox(message: p.warningText!),
            ],
            if (p.isPending) ...[
              10.h.ph,
              NluMissingInfoChips(
                proposal: p,
                onPickDate: widget.onPickDateChip,
                onPickAmPm: widget.onPickAmPmChip,
                onPickTask: (task) =>
                    widget.onUpdate((cur) => cur.copyWith(targetActivity: task)),
                onPickReplacePriority: (prio) =>
                    widget.onUpdate((cur) => cur.copyWith(replacePriority: prio)),
              ),
              Row(
                children: [
                  Expanded(
                    child: Opacity(
                      opacity: p.hasMissingRequiredInfo ? 0.45 : 1.0,
                      child: BouncyTap(
                        onTap:
                            p.hasMissingRequiredInfo ? null : widget.onExecute,
                        child: Container(
                          height: 40.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: palette.accentPrimary,
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Text(
                            s.nevoExecuteButton,
                            style: AppTextStyles.font14Bold.copyWith(
                              color: palette.onAccent,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  8.w.pw,
                  BouncyTap(
                    onTap: widget.onCancel,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 10.h,
                      ),
                      child: Text(
                        s.nevoCancelButton,
                        style: AppTextStyles.font13Regular.copyWith(
                          fontWeight: FontWeight.w600,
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
    );
  }

  Widget _buildBody(
    BuildContext context,
    NvioPalette palette,
    S s,
    bool isRtl,
    NluProposalModel p,
  ) {
    switch (p.type) {
      case NluProposalType.add:
      case NluProposalType.move:
        if (!p.isPending || !_isEditing) {
          final activity = p.type == NluProposalType.add
              ? p.activityTitle
              : p.targetActivity;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (activity.isNotEmpty)
                _SummaryRow(label: s.nevoFieldActivity, value: activity),
              if (p.dateLabel.isNotEmpty)
                _SummaryRow(label: s.nevoFieldDate, value: p.dateLabel),
              if (p.startTime != null || p.endTime != null)
                _SummaryRow(
                  label: '${s.nevoFieldStartTime} / ${s.nevoFieldEndTime}',
                  value:
                      '${_formatTime(context, p.startTime)} — ${_formatTime(context, p.endTime)}',
                ),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (p.type == NluProposalType.add) ...[
              _InlineTextField(
                label: s.nevoFieldActivity,
                controller: _titleController,
                onChanged: (v) =>
                    widget.onUpdate((cur) => cur.copyWith(activityTitle: v)),
              ),
              10.h.ph,
            ] else if (p.targetActivity.isNotEmpty) ...[
              _SummaryRow(label: s.nevoFieldTarget, value: p.targetActivity),
              8.h.ph,
            ],
            _PickerFieldTile(
              label: s.nevoFieldDate,
              value: p.dateLabel.isEmpty ? '—' : p.dateLabel,
              icon: Icons.calendar_today_rounded,
              onTap: _pickDate,
            ),
            10.h.ph,
            Row(
              children: [
                Expanded(
                  child: _PickerFieldTile(
                    label: s.nevoFieldStartTime,
                    value: _formatTime(context, p.startTime),
                    icon: Icons.schedule_rounded,
                    onTap: () => _pickTime(isStart: true),
                  ),
                ),
                8.w.pw,
                Expanded(
                  child: _PickerFieldTile(
                    label: s.nevoFieldEndTime,
                    value: _formatTime(context, p.endTime),
                    icon: Icons.schedule_rounded,
                    onTap: () => _pickTime(isStart: false),
                  ),
                ),
              ],
            ),
            if (p.type == NluProposalType.add) ...[
              10.h.ph,
              Row(
                children: [
                  Expanded(
                    child: _InlineTextField(
                      label: s.nevoFieldDuration,
                      controller: _durationController,
                      keyboardType: TextInputType.number,
                      onChanged: (v) {
                        final parsed = int.tryParse(v);
                        if (parsed != null && parsed > 0) {
                          widget.onUpdate(
                            (cur) => cur.copyWith(durationMinutes: parsed),
                          );
                        }
                      },
                    ),
                  ),
                  12.w.pw,
                  BouncyTap(
                    onTap: () => widget.onUpdate(
                      (cur) => cur.copyWith(isImportant: !cur.isImportant),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: p.isImportant,
                          onChanged: (v) => widget.onUpdate(
                            (cur) => cur.copyWith(isImportant: v ?? false),
                          ),
                          activeColor: palette.accentPrimary,
                        ),
                        Text(
                          s.nevoFieldImportant,
                          style: AppTextStyles.font13Regular.copyWith(
                            color: palette.titleColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ],
        );

      case NluProposalType.del:
      case NluProposalType.prio:
        return p.targetActivity.isEmpty
            ? const SizedBox.shrink()
            : _SummaryRow(label: s.nevoFieldTarget, value: p.targetActivity);

      case NluProposalType.parea:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SummaryRow(label: s.nevoFieldArea, value: p.areaName),
            _SummaryRow(
              label: s.nevoFieldCurrentPriorities,
              value: p.currentPriorities.join(isRtl ? '، ' : ', '),
            ),
            if (p.replacePriority != null)
              _SummaryRow(
                label: s.nevoFieldWillReplace,
                value: p.replacePriority!,
              ),
          ],
        );

      case NluProposalType.light:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final task in p.postponeTasks)
              Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: Text(
                  '• $task',
                  style: AppTextStyles.font13Regular.copyWith(
                    color: palette.bodyColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
          ],
        );

      case NluProposalType.org:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (int i = 0; i < p.orderedTasks.length; i++)
              Padding(
                padding: EdgeInsets.only(bottom: 5.h),
                child: Text(
                  '${i + 1}. ${p.orderedTasks[i]}',
                  style: AppTextStyles.font13Regular.copyWith(
                    color: palette.bodyColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
          ],
        );
    }
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: AppTextStyles.font12SemiBold.copyWith(
              color: palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.font13Regular.copyWith(
                fontWeight: FontWeight.w600,
                color: palette.titleColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InlineTextField extends StatelessWidget {
  const _InlineTextField({
    required this.label,
    required this.controller,
    required this.onChanged,
    this.keyboardType,
  });

  final String label;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: AppTextStyles.font12SemiBold.copyWith(
            color: palette.mutedColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        4.h.ph,
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          onChanged: onChanged,
          style: AppTextStyles.font13Regular.copyWith(
            color: palette.titleColor,
            letterSpacing: isRtl ? 0 : null,
          ),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: palette.elevatedSurface,
            contentPadding:
                EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: palette.elevatedBorder, width: 1.w),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: palette.accentLight, width: 1.3.w),
            ),
          ),
        ),
      ],
    );
  }
}

class _PickerFieldTile extends StatelessWidget {
  const _PickerFieldTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 9.h),
        decoration: BoxDecoration(
          color: palette.elevatedSurface,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: palette.elevatedBorder, width: 1.w),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTextStyles.font12Regular.copyWith(
                      fontSize: 10.5.sp,
                      color: palette.mutedColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.font13Regular.copyWith(
                      fontWeight: FontWeight.w600,
                      color: palette.titleColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ],
              ),
            ),
            Icon(icon, size: 16.sp, color: palette.accentLight),
          ],
        ),
      ),
    );
  }
}
