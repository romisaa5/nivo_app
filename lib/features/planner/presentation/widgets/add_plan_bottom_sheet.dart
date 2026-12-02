import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_cubit.dart';
import 'package:nivo/features/planner/presentation/cubit/planner_state.dart';
import 'package:nivo/generated/l10n.dart';

/// Draggable modal bottom sheet to add a quick micro-step suggestion from
/// active Growth areas or write a custom planned activity.
class AddPlanBottomSheet extends StatefulWidget {
  const AddPlanBottomSheet({
    super.key,
    required this.activeAreas,
    required this.priorityAreas,
  });

  final Set<LifeAreaId> activeAreas;
  final List<LifeAreaId> priorityAreas;

  static Future<void> show(
    BuildContext context, {
    required Set<LifeAreaId> activeAreas,
    required List<LifeAreaId> priorityAreas,
  }) {
    final cubit = context.read<PlannerCubit>();
    final palette = NvioPalette.of(context);

    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: palette.cardBackground,
      barrierColor: palette.sheetBackdrop,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: AddPlanBottomSheet(
          activeAreas: activeAreas,
          priorityAreas: priorityAreas,
        ),
      ),
    );
  }

  @override
  State<AddPlanBottomSheet> createState() => _AddPlanBottomSheetState();
}

class _AddPlanBottomSheetState extends State<AddPlanBottomSheet> {
  final _titleController = TextEditingController();
  final _minutesController = TextEditingController(text: '15');
  DateTime? _selectedDate;
  bool _showTitleError = false;
  bool _showQuickAddedBanner = false;

  static const _quickDurations = [15, 30, 45, 60];

  @override
  void dispose() {
    _titleController.dispose();
    _minutesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked == null || !mounted) return;
    setState(() => _selectedDate = picked);
  }

  void _addSuggestion(LifeAreaId areaId, S s) {
    final isPriority = widget.priorityAreas.contains(areaId);
    context.read<PlannerCubit>().addTask(
          title: areaId.microStep(s),
          durationMinutes: areaId.microStepMinutes,
          areaId: areaId,
          isImportant: isPriority,
          suggestionAreaId: areaId,
        );
    HapticFeedback.lightImpact();
    setState(() => _showQuickAddedBanner = true);
    AppSnackBar.showSuccess(context, s.plannerSheetAddedSuggestionSnackbar);
  }

  void _submitCustom() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() => _showTitleError = true);
      HapticFeedback.lightImpact();
      return;
    }

    final parsed = int.tryParse(_minutesController.text.trim()) ?? 15;
    final minutes = parsed.clamp(5, 240);

    context.read<PlannerCubit>().addTask(
          title: title,
          durationMinutes: minutes,
          scheduledDate: _selectedDate,
        );
    HapticFeedback.lightImpact();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final locale = Localizations.localeOf(context).languageCode;
    final viewInsets = MediaQuery.viewInsetsOf(context).bottom;
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom;
    final currentMinutes = int.tryParse(_minutesController.text.trim()) ?? 15;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.84,
      minChildSize: 0.55,
      maxChildSize: 0.94,
      builder: (context, scrollController) {
        return Padding(
          padding: EdgeInsetsDirectional.only(bottom: viewInsets),
          child: BlocBuilder<PlannerCubit, PlannerState>(
            builder: (context, state) {
              final suggestions = state.unaddedSuggestionAreas(
                widget.activeAreas,
                widget.priorityAreas,
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  12.h.ph,
                  Center(
                    child: Container(
                      width: 40.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: palette.sheetHandle,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                    ),
                  ),
                  14.h.ph,
                  Expanded(
                    child: ListView(
                      controller: scrollController,
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsetsDirectional.fromSTEB(
                        20.w,
                        0,
                        20.w,
                        20.h + bottomPadding,
                      ),
                      children: [
                        if (suggestions.isNotEmpty) ...[
                          Text(
                            s.plannerSheetSuggestionsTitle,
                            style: AppTextStyles.font14Bold.copyWith(
                              color: palette.titleColor,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                          if (_showQuickAddedBanner) ...[
                            8.h.ph,
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 8.h,
                              ),
                              decoration: BoxDecoration(
                                color: palette.successSoftFill,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Text(
                                s.plannerSheetAddedSuggestionSnackbar,
                                style: AppTextStyles.font12SemiBold.copyWith(
                                  color: palette.successColor,
                                  letterSpacing: isRtl ? 0 : null,
                                ),
                              ),
                            ),
                          ],
                          10.h.ph,
                          for (int i = 0; i < suggestions.length; i++) ...[
                            _SuggestionRow(
                              areaId: suggestions[i],
                              isPriority:
                                  widget.priorityAreas.contains(suggestions[i]),
                              onAddTap: () => _addSuggestion(suggestions[i], s),
                            ),
                            if (i < suggestions.length - 1) 8.h.ph,
                          ],
                          18.h.ph,
                          Divider(color: palette.dividerColor, height: 1),
                          18.h.ph,
                        ],
                        Text(
                          s.plannerSheetWriteOwnTitle,
                          style: AppTextStyles.font16Bold.copyWith(
                            color: palette.titleColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                        12.h.ph,
                        Text(
                          s.plannerSheetActivityLabel,
                          style: AppTextStyles.font12SemiBold.copyWith(
                            color: palette.mutedColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                        6.h.ph,
                        TextField(
                          controller: _titleController,
                          maxLength: 80,
                          onChanged: (_) {
                            if (_showTitleError) {
                              setState(() => _showTitleError = false);
                            }
                          },
                          onTapOutside: (_) =>
                              FocusManager.instance.primaryFocus?.unfocus(),
                          cursorColor: palette.accentLight,
                          style: AppTextStyles.font14Regular.copyWith(
                            color: palette.titleColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                          decoration: _fieldDecoration(
                            palette: palette,
                            hint: s.plannerSheetActivityHint,
                            errorText: _showTitleError
                                ? s.plannerSheetActivityError
                                : null,
                            isRtl: isRtl,
                          ),
                        ),
                        10.h.ph,
                        Text(
                          s.plannerSheetMinutesLabel,
                          style: AppTextStyles.font12SemiBold.copyWith(
                            color: palette.mutedColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                        8.h.ph,
                        Wrap(
                          spacing: 8.w,
                          runSpacing: 8.h,
                          children: [
                            for (final mins in _quickDurations)
                              BouncyTap(
                                onTap: () {
                                  HapticFeedback.selectionClick();
                                  setState(() {
                                    _minutesController.text = '$mins';
                                  });
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 13.w,
                                    vertical: 7.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: currentMinutes == mins
                                        ? palette.accentSoftFill
                                        : palette.elevatedSurface,
                                    borderRadius: BorderRadius.circular(100.r),
                                    border: Border.all(
                                      color: currentMinutes == mins
                                          ? palette.accentBorder
                                          : palette.elevatedBorder,
                                      width: 1.w,
                                    ),
                                  ),
                                  child: Text(
                                    s.homeDurationMinutes(mins),
                                    style: AppTextStyles.font12SemiBold.copyWith(
                                      color: currentMinutes == mins
                                          ? palette.accentLight
                                          : palette.bodyColor,
                                      letterSpacing: isRtl ? 0 : null,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        10.h.ph,
                        TextField(
                          controller: _minutesController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChanged: (_) => setState(() {}),
                          onTapOutside: (_) =>
                              FocusManager.instance.primaryFocus?.unfocus(),
                          cursorColor: palette.accentLight,
                          style: AppTextStyles.font14Regular.copyWith(
                            color: palette.titleColor,
                          ),
                          decoration: _fieldDecoration(
                            palette: palette,
                            hint: '15',
                            isRtl: isRtl,
                          ),
                        ),
                        12.h.ph,
                        Text(
                          s.plannerSheetDateLabel,
                          style: AppTextStyles.font12SemiBold.copyWith(
                            color: palette.mutedColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                        6.h.ph,
                        BouncyTap(
                          onTap: _pickDate,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 12.h,
                            ),
                            decoration: BoxDecoration(
                              color: palette.elevatedSurface,
                              borderRadius: BorderRadius.circular(14.r),
                              border: Border.all(
                                color: palette.elevatedBorder,
                                width: 1.w,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.calendar_today_rounded,
                                  size: 17.sp,
                                  color: palette.accentLight,
                                ),
                                10.w.pw,
                                Expanded(
                                  child: Text(
                                    _selectedDate == null
                                        ? s.plannerSheetTodayDefault
                                        : DateFormat('EEE, d MMM', locale)
                                            .format(_selectedDate!),
                                    style: AppTextStyles.font13Regular.copyWith(
                                      color: palette.titleColor,
                                      letterSpacing: isRtl ? 0 : null,
                                    ),
                                  ),
                                ),
                                if (_selectedDate != null)
                                  GestureDetector(
                                    onTap: () =>
                                        setState(() => _selectedDate = null),
                                    child: Icon(
                                      Icons.close_rounded,
                                      size: 18.sp,
                                      color: palette.mutedColor,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        22.h.ph,
                        BouncyTap(
                          onTap: _submitCustom,
                          child: Container(
                            height: 46.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: palette.accentPrimary,
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: Text(
                              s.plannerSheetAddSubmit,
                              style: AppTextStyles.font14Bold.copyWith(
                                color: palette.onAccent,
                                letterSpacing: isRtl ? 0 : null,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  InputDecoration _fieldDecoration({
    required NvioPalette palette,
    required String hint,
    required bool isRtl,
    String? errorText,
  }) {
    return InputDecoration(
      filled: true,
      fillColor: palette.elevatedSurface,
      hintText: hint,
      errorText: errorText,
      hintStyle: AppTextStyles.font13Regular.copyWith(
        color: palette.mutedColor,
        letterSpacing: isRtl ? 0 : null,
      ),
      counterStyle: AppTextStyles.font12Regular.copyWith(
        color: palette.mutedColor,
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: palette.elevatedBorder, width: 1.w),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: palette.accentLight, width: 1.3.w),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: palette.errorColor, width: 1.2.w),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: palette.errorColor, width: 1.3.w),
      ),
    );
  }
}

class _SuggestionRow extends StatelessWidget {
  const _SuggestionRow({
    required this.areaId,
    required this.isPriority,
    required this.onAddTap,
  });

  final LifeAreaId areaId;
  final bool isPriority;
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: palette.elevatedSurface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isPriority ? palette.accentBorder : palette.elevatedBorder,
          width: 1.w,
        ),
      ),
      child: Row(
        children: [
          Icon(areaId.icon, size: 18.sp, color: palette.accentLight),
          10.w.pw,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  areaId.microStep(s),
                  style: AppTextStyles.font13Regular.copyWith(
                    fontWeight: FontWeight.w600,
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                3.h.ph,
                Wrap(
                  spacing: 6.w,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (isPriority)
                      NvioChip(
                        label: s.growthPriorityChip,
                        variant: NvioChipVariant.experimental,
                        fontSize: 10.sp,
                      ),
                    Text(
                      '${areaId.title(s)} · ${s.homeDurationMinutes(areaId.microStepMinutes)}',
                      style: AppTextStyles.font12Regular.copyWith(
                        fontSize: 11.sp,
                        color: palette.mutedColor,
                        letterSpacing: isRtl ? 0 : null,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          8.w.pw,
          BouncyTap(
            onTap: onAddTap,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
              decoration: BoxDecoration(
                color: palette.accentSoftFill,
                borderRadius: BorderRadius.circular(100.r),
                border: Border.all(color: palette.accentBorder, width: 1.w),
              ),
              child: Text(
                s.plannerSheetQuickAdd,
                style: AppTextStyles.font12Bold.copyWith(
                  color: palette.accentLight,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
