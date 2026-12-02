import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/growth/data/models/reflection_note_model.dart';

/// Compact tile displaying a saved personal reflection note and delete trigger.
class ReflectionNoteTile extends StatelessWidget {
  const ReflectionNoteTile({
    super.key,
    required this.note,
    required this.onDelete,
  });

  final ReflectionNoteModel note;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final locale = Localizations.localeOf(context).languageCode;
    final dateLabel = DateFormat('d MMM', locale).format(note.createdAt);

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: palette.elevatedSurface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: palette.elevatedBorder, width: 1.w),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dateLabel,
                  style: AppTextStyles.font12Regular.copyWith(
                    fontSize: 11.sp,
                    color: palette.mutedColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                4.h.ph,
                Text(
                  note.text,
                  style: AppTextStyles.font13Regular.copyWith(
                    color: palette.titleColor,
                    height: 1.48,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ],
            ),
          ),
          6.w.pw,
          BouncyTap(
            onTap: onDelete,
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Icon(
                Icons.delete_outline_rounded,
                size: 18.sp,
                color: palette.mutedColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
