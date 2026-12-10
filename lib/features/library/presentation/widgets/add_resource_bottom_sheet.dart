import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/features/library/presentation/cubit/library_cubit.dart';
import 'package:nivo/generated/l10n.dart';

/// Draggable modal bottom sheet to save a new resource into [LibraryCubit].
class AddResourceBottomSheet extends StatefulWidget {
  const AddResourceBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    final cubit = context.read<LibraryCubit>();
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
        child: const AddResourceBottomSheet(),
      ),
    );
  }

  @override
  State<AddResourceBottomSheet> createState() => _AddResourceBottomSheetState();
}

class _AddResourceBottomSheetState extends State<AddResourceBottomSheet> {
  final _titleController = TextEditingController();
  final _urlController = TextEditingController();
  final _tagsController = TextEditingController();
  final _noteController = TextEditingController();
  ResourceType _selectedType = ResourceType.book;
  LifeAreaId? _selectedArea;
  bool _showTitleError = false;

  @override
  void dispose() {
    _titleController.dispose();
    _urlController.dispose();
    _tagsController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _save() {
    final s = S.of(context);
    if (_titleController.text.trim().isEmpty) {
      setState(() => _showTitleError = true);
      HapticFeedback.lightImpact();
      return;
    }

    context.read<LibraryCubit>().addResource(
          title: _titleController.text,
          url: _urlController.text,
          tagsRaw: _tagsController.text,
          note: _noteController.text,
          type: _selectedType,
          areaId: _selectedArea,
        );
    HapticFeedback.lightImpact();
    Navigator.of(context).pop();
    AppSnackBar.showSuccess(context, s.librarySavedSnackbar);
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final viewInsets = MediaQuery.viewInsetsOf(context).bottom;
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.82,
      minChildSize: 0.55,
      maxChildSize: 0.94,
      builder: (context, scrollController) {
        return Padding(
          padding: EdgeInsetsDirectional.only(bottom: viewInsets),
          child: Column(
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
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  s.libraryAddSheetTitle,
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              12.h.ph,
              Expanded(
                child: ListView(
                  controller: scrollController,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsetsDirectional.fromSTEB(
                    20.w,
                    4.h,
                    20.w,
                    20.h + bottomPadding,
                  ),
                  children: [
                    _SheetField(
                      label: s.libraryTitleLabel,
                      hint: s.libraryTitleHint,
                      controller: _titleController,
                      maxLength: 80,
                      errorText:
                          _showTitleError ? s.libraryTitleRequiredError : null,
                      onChanged: (_) {
                        if (_showTitleError) {
                          setState(() => _showTitleError = false);
                        }
                      },
                    ),
                    12.h.ph,
                    _SheetField(
                      label: s.libraryLinkLabel,
                      hint: s.libraryLinkHint,
                      controller: _urlController,
                      maxLength: 200,
                      keyboardType: TextInputType.url,
                      textDirection: TextDirection.ltr,
                    ),
                    12.h.ph,
                    _SheetField(
                      label: s.libraryTagsLabel,
                      hint: s.libraryTagsHint,
                      controller: _tagsController,
                      maxLength: 60,
                    ),
                    12.h.ph,
                    _SheetField(
                      label: s.libraryNoteLabel,
                      hint: s.libraryNoteHint,
                      controller: _noteController,
                      maxLength: 160,
                      maxLines: 3,
                    ),
                    14.h.ph,
                    Text(
                      s.libraryTypeLabel,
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
                        for (final type in ResourceType.values)
                          _SelectablePill(
                            label: type.label(s),
                            icon: type.icon,
                            isSelected: type == _selectedType,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              setState(() => _selectedType = type);
                            },
                          ),
                      ],
                    ),
                    16.h.ph,
                    Text(
                      s.libraryAreaLabel,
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
                        for (final area in LifeAreaId.values)
                          _SelectablePill(
                            label: area.title(s),
                            icon: area.icon,
                            isSelected: area == _selectedArea,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              setState(() {
                                _selectedArea =
                                    _selectedArea == area ? null : area;
                              });
                            },
                          ),
                      ],
                    ),
                    22.h.ph,
                    BouncyTap(
                      onTap: _save,
                      child: Container(
                        height: 46.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: palette.accentPrimary,
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        child: Text(
                          s.librarySaveButton,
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
          ),
        );
      },
    );
  }
}

class _SheetField extends StatelessWidget {
  const _SheetField({
    required this.label,
    required this.hint,
    required this.controller,
    required this.maxLength,
    this.maxLines = 1,
    this.keyboardType,
    this.textDirection,
    this.errorText,
    this.onChanged,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final int maxLength;
  final int maxLines;
  final TextInputType? keyboardType;
  final TextDirection? textDirection;
  final String? errorText;
  final ValueChanged<String>? onChanged;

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
        6.h.ph,
        TextField(
          controller: controller,
          maxLength: maxLength,
          maxLines: maxLines,
          minLines: 1,
          keyboardType: keyboardType,
          textDirection: textDirection,
          onChanged: onChanged,
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          cursorColor: palette.accentLight,
          style: AppTextStyles.font14Regular.copyWith(
            color: palette.titleColor,
            letterSpacing: isRtl && textDirection == null ? 0 : null,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: palette.elevatedSurface,
            hintText: hint,
            errorText: errorText,
            hintStyle: AppTextStyles.font13Regular.copyWith(
              color: palette.mutedColor,
              letterSpacing: isRtl && textDirection == null ? 0 : null,
            ),
            counterStyle: AppTextStyles.font12Regular.copyWith(
              color: palette.mutedColor,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 11.h,
            ),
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
          ),
        ),
      ],
    );
  }
}

class _SelectablePill extends StatelessWidget {
  const _SelectablePill({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
        decoration: BoxDecoration(
          color:
              isSelected ? palette.accentSoftFill : palette.elevatedSurface,
          borderRadius: BorderRadius.circular(100.r),
          border: Border.all(
            color: isSelected ? palette.accentBorder : palette.elevatedBorder,
            width: 1.w,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 15.sp,
              color: isSelected ? palette.accentLight : palette.mutedColor,
            ),
            6.w.pw,
            Text(
              label,
              style: AppTextStyles.font12SemiBold.copyWith(
                color: isSelected ? palette.accentLight : palette.bodyColor,
                letterSpacing: isRtl ? 0 : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
