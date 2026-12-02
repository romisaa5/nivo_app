import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/generated/l10n.dart';

/// Header for Library ("مكتبتي") with title, calm subtitle, and compact
/// `+ إضافة` button opening the Add Resource bottom sheet.
class LibraryHeader extends StatelessWidget {
  const LibraryHeader({
    super.key,
    required this.onAddTap,
  });

  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                s.libraryTitle,
                style: AppTextStyles.font24Bold.copyWith(
                  color: palette.titleColor,
                  letterSpacing: isRtl ? 0 : null,
                ),
              ),
            ),
            8.w.pw,
            BouncyTap(
              onTap: onAddTap,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: palette.accentPrimary,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Text(
                  s.libraryAddButton,
                  style: AppTextStyles.font13Regular.copyWith(
                    fontWeight: FontWeight.w700,
                    color: palette.onAccent,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
            ),
          ],
        ),
        6.h.ph,
        Text(
          s.librarySubtitle,
          style: AppTextStyles.font13Regular.copyWith(
            color: palette.mutedColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ],
    );
  }
}
