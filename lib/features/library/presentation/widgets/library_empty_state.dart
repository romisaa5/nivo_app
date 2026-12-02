import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nevo_mascot_bubble.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Calm empty state for [LibraryView] with Nevo mascot bubble and actions to
/// reset active filters or save a new resource.
class LibraryEmptyState extends StatelessWidget {
  const LibraryEmptyState({
    super.key,
    required this.hasActiveFilters,
    required this.onResetFilters,
    required this.onAddTap,
  });

  final bool hasActiveFilters;
  final VoidCallback onResetFilters;
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return NvioCard(
      style: NvioCardStyle.dashed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          NevoMascotBubble(
            message: s.libraryEmptyBubble,
            mascotSize: 82,
          ),
          16.h.ph,
          Row(
            children: [
              if (hasActiveFilters) ...[
                Expanded(
                  child: BouncyTap(
                    onTap: onResetFilters,
                    child: Container(
                      height: 42.h,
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
                        s.libraryResetFiltersButton,
                        style: AppTextStyles.font13Regular.copyWith(
                          fontWeight: FontWeight.w600,
                          color: palette.bodyColor,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                    ),
                  ),
                ),
                10.w.pw,
              ],
              Expanded(
                child: BouncyTap(
                  onTap: onAddTap,
                  child: Container(
                    height: 42.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: palette.accentSoftFill,
                      borderRadius: BorderRadius.circular(100.r),
                      border:
                          Border.all(color: palette.accentBorder, width: 1.w),
                    ),
                    child: Text(
                      s.libraryAddButton,
                      style: AppTextStyles.font13Regular.copyWith(
                        fontWeight: FontWeight.w700,
                        color: palette.accentLight,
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
    );
  }
}
