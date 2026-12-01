import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/utils/app_images.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/generated/l10n.dart';

/// Top bar displayed during active and post-session flows when the bottom
/// navigation bar is hidden.
class ActiveSessionTopBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ActiveSessionTopBar({super.key});

  @override
  Size get preferredSize => Size.fromHeight(58.h);

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);

    return Container(
      decoration: BoxDecoration(
        color: palette.appBarBackground,
        border: Border(
          bottom: BorderSide(color: palette.dividerColor, width: 1.w),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 56.h,
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
            child: Row(
              children: [
                Container(
                  width: 32.w,
                  height: 32.w,
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: palette.elevatedSurface,
                    border: Border.all(
                      color: palette.accentBorder,
                      width: 1.w,
                    ),
                  ),
                  child: Image.asset(
                    AppImages.nivoMascot,
                    fit: BoxFit.contain,
                  ),
                ),
                8.w.pw,
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.font18Bold.copyWith(
                      letterSpacing: 1.1,
                    ),
                    children: [
                      TextSpan(
                        text: 'NVI',
                        style: TextStyle(color: palette.titleColor),
                      ),
                      TextSpan(
                        text: 'O',
                        style: TextStyle(color: palette.accentLight),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                NvioChip(
                  label: s.focusInProgressTopBar,
                  variant: NvioChipVariant.experimental,
                  icon: Icons.timelapse_rounded,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
