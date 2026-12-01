import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/generated/l10n.dart';

/// Animated modal bottom sheet allowing mock editing of the user's display
/// name.
class EditProfileSheet extends StatefulWidget {
  const EditProfileSheet({
    super.key,
    required this.initialName,
  });

  final String initialName;

  static Future<String?> show(
    BuildContext context, {
    required String initialName,
  }) {
    final palette = NvioPalette.of(context);
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: palette.cardBackground.withValues(alpha: 0),
      barrierColor: palette.sheetBackdrop,
      builder: (_) => EditProfileSheet(initialName: initialName),
    );
  }

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(_nameController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    OutlineInputBorder buildBorder(Color color, {double width = 1.0}) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.r),
        borderSide: BorderSide(color: color, width: width.w),
      );
    }

    final sheet = SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
          decoration: BoxDecoration(
            color: palette.cardBackground,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            border: Border(
              top: BorderSide(color: palette.cardBorder, width: 1.w),
            ),
          ),
          child: Form(
            key: _formKey,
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
                18.h.ph,
                Text(
                  s.profileEditSheetTitle,
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                4.h.ph,
                Text(
                  s.profileEditSheetSubtitle,
                  style: AppTextStyles.font13Regular.copyWith(
                    color: palette.mutedColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                16.h.ph,
                Text(
                  s.profileEditNameLabel,
                  style: AppTextStyles.font14SemiBold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                8.h.ph,
                TextFormField(
                  controller: _nameController,
                  autofocus: true,
                  cursorColor: palette.accentLight,
                  style: AppTextStyles.font14Medium.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) return s.authNameRequiredError;
                    if (trimmed.length < 2) return s.authNameLengthError;
                    return null;
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: palette.elevatedSurface,
                    hintText: s.profileEditNameHint,
                    hintStyle: AppTextStyles.font14Regular.copyWith(
                      color: palette.mutedColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 14.h,
                    ),
                    enabledBorder: buildBorder(palette.elevatedBorder),
                    focusedBorder: buildBorder(palette.accentLight, width: 1.4),
                    errorBorder: buildBorder(palette.errorColor, width: 1.2),
                    focusedErrorBorder:
                        buildBorder(palette.errorColor, width: 1.4),
                  ),
                ),
                20.h.ph,
                Row(
                  children: [
                    Expanded(
                      child: BouncyTap(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          height: 46.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: palette.elevatedSurface,
                            borderRadius: BorderRadius.circular(100.r),
                            border: Border.all(
                              color: palette.elevatedBorder,
                              width: 1.w,
                            ),
                          ),
                          child: Text(
                            s.shellCancel,
                            style: AppTextStyles.font14SemiBold.copyWith(
                              color: palette.bodyColor,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                        ),
                      ),
                    ),
                    12.w.pw,
                    Expanded(
                      child: BouncyTap(
                        onTap: _save,
                        child: Container(
                          height: 46.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: palette.accentPrimary,
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Text(
                            s.profileEditSaveButton,
                            style: AppTextStyles.font14Bold.copyWith(
                              color: palette.onAccent,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (disableAnimations) return sheet;
    return sheet
        .animate()
        .fadeIn(duration: 220.ms)
        .slideY(begin: 0.14, end: 0, duration: 360.ms, curve: Curves.easeOutBack);
  }
}
