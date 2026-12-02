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
import 'package:nivo/features/planner/presentation/cubit/planner_cubit.dart';
import 'package:nivo/generated/l10n.dart';

/// Clean modal bottom sheet for adding an important exam or submission
/// deadline to [PlannerCubit].
class AddDeadlineBottomSheet extends StatefulWidget {
  const AddDeadlineBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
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
        child: const AddDeadlineBottomSheet(),
      ),
    );
  }

  @override
  State<AddDeadlineBottomSheet> createState() => _AddDeadlineBottomSheetState();
}

class _AddDeadlineBottomSheetState extends State<AddDeadlineBottomSheet> {
  final _titleController = TextEditingController();
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 2));
  bool _showTitleError = false;

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: now.subtract(const Duration(days: 7)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked == null || !mounted) return;
    setState(() => _selectedDate = picked);
  }

  void _submit() {
    final s = S.of(context);
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() => _showTitleError = true);
      HapticFeedback.lightImpact();
      return;
    }

    context.read<PlannerCubit>().addDeadline(
          title: title,
          dueDate: _selectedDate,
        );
    HapticFeedback.lightImpact();
    Navigator.of(context).pop();
    AppSnackBar.showSuccess(context, s.plannerDeadlineAddedSnackbar);
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final locale = Localizations.localeOf(context).languageCode;
    final viewInsets = MediaQuery.viewInsetsOf(context).bottom;
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          20.w,
          12.h,
          20.w,
          20.h + viewInsets + bottomPadding,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
            16.h.ph,
            Text(
              s.plannerDeadlineSheetTitle,
              style: AppTextStyles.font18Bold.copyWith(
                color: palette.titleColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            14.h.ph,
            Text(
              s.plannerDeadlineTitleLabel,
              style: AppTextStyles.font12SemiBold.copyWith(
                color: palette.mutedColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            6.h.ph,
            TextField(
              controller: _titleController,
              maxLength: 60,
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
              decoration: InputDecoration(
                filled: true,
                fillColor: palette.elevatedSurface,
                hintText: s.plannerDeadlineTitleHint,
                errorText: _showTitleError ? s.plannerDeadlineTitleError : null,
                hintStyle: AppTextStyles.font13Regular.copyWith(
                  color: palette.mutedColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
                counterStyle: AppTextStyles.font12Regular.copyWith(
                  color: palette.mutedColor,
                ),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide:
                      BorderSide(color: palette.elevatedBorder, width: 1.w),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide:
                      BorderSide(color: palette.accentLight, width: 1.3.w),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide:
                      BorderSide(color: palette.errorColor, width: 1.2.w),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14.r),
                  borderSide:
                      BorderSide(color: palette.errorColor, width: 1.3.w),
                ),
              ),
            ),
            10.h.ph,
            Text(
              s.plannerDeadlineDateLabel,
              style: AppTextStyles.font12SemiBold.copyWith(
                color: palette.mutedColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
            6.h.ph,
            BouncyTap(
              onTap: _pickDate,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: palette.elevatedSurface,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: palette.elevatedBorder, width: 1.w),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.event_rounded,
                      size: 18.sp,
                      color: palette.accentLight,
                    ),
                    10.w.pw,
                    Expanded(
                      child: Text(
                        DateFormat('EEE, d MMM yyyy', locale)
                            .format(_selectedDate),
                        style: AppTextStyles.font13Regular.copyWith(
                          color: palette.titleColor,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            20.h.ph,
            BouncyTap(
              onTap: _submit,
              child: Container(
                height: 46.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: palette.accentPrimary,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Text(
                  s.plannerDeadlineSubmit,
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
    );
  }
}
