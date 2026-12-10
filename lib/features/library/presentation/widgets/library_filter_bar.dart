import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/generated/l10n.dart';

/// Segmented status filter, horizontal `#Tag` chips, and conditional Life Area
/// filter banner inside [LibraryView].
class LibraryFilterBar extends StatelessWidget {
  const LibraryFilterBar({
    super.key,
    required this.statusFilter,
    required this.availableTags,
    required this.selectedTag,
    required this.selectedArea,
    required this.onStatusSelected,
    required this.onTagTapped,
    required this.onClearArea,
  });

  final ResourceStatusFilter statusFilter;
  final List<String> availableTags;
  final String? selectedTag;
  final LifeAreaId? selectedArea;
  final ValueChanged<ResourceStatusFilter> onStatusSelected;
  final ValueChanged<String> onTagTapped;
  final VoidCallback onClearArea;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              for (int i = 0; i < ResourceStatusFilter.values.length; i++) ...[
                _StatusFilterPill(
                  label: ResourceStatusFilter.values[i].label(s),
                  isSelected: ResourceStatusFilter.values[i] == statusFilter,
                  disableAnimations: disableAnimations,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onStatusSelected(ResourceStatusFilter.values[i]);
                  },
                ),
                if (i < ResourceStatusFilter.values.length - 1) 8.w.pw,
              ],
            ],
          ),
        ),
        if (availableTags.isNotEmpty) ...[
          10.h.ph,
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                for (int i = 0; i < availableTags.length; i++) ...[
                  _TagFilterChip(
                    tag: availableTags[i],
                    isSelected: availableTags[i] == selectedTag,
                    disableAnimations: disableAnimations,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onTagTapped(availableTags[i]);
                    },
                  ),
                  if (i < availableTags.length - 1) 8.w.pw,
                ],
              ],
            ),
          ),
        ],
        AnimatedSize(
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          child: selectedArea == null
              ? const SizedBox.shrink()
              : Padding(
                  padding: EdgeInsetsDirectional.only(top: 10.h),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: palette.accentSoftFill,
                      borderRadius: BorderRadius.circular(14.r),
                      border:
                          Border.all(color: palette.accentBorder, width: 1.w),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          selectedArea!.icon,
                          size: 16.sp,
                          color: palette.accentLight,
                        ),
                        8.w.pw,
                        Expanded(
                          child: Text(
                            s.libraryAreaFilterPrefix(selectedArea!.title(s)),
                            style: AppTextStyles.font12SemiBold.copyWith(
                              color: palette.titleColor,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                        ),
                        BouncyTap(
                          onTap: onClearArea,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: palette.cardBackground,
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: Text(
                              s.libraryClearAreaButton,
                              style: AppTextStyles.font12Bold.copyWith(
                                color: palette.accentLight,
                                letterSpacing: isRtl ? 0 : null,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

class _StatusFilterPill extends StatelessWidget {
  const _StatusFilterPill({
    required this.label,
    required this.isSelected,
    required this.disableAnimations,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final bool disableAnimations;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final duration =
        disableAnimations ? Duration.zero : const Duration(milliseconds: 220);

    return BouncyTap(
      onTap: onTap,
      child: AnimatedScale(
        scale: isSelected ? 1.03 : 1.0,
        duration: duration,
        curve: Curves.easeOutBack,
        child: AnimatedContainer(
          duration: duration,
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
          decoration: BoxDecoration(
            color:
                isSelected ? palette.accentPrimary : palette.cardBackground,
            borderRadius: BorderRadius.circular(100.r),
            border: Border.all(
              color: isSelected ? palette.accentLight : palette.cardBorder,
              width: 1.w,
            ),
          ),
          child: Text(
            label,
            style: AppTextStyles.font12SemiBold.copyWith(
              color: isSelected ? palette.onAccent : palette.bodyColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
      ),
    );
  }
}

class _TagFilterChip extends StatelessWidget {
  const _TagFilterChip({
    required this.tag,
    required this.isSelected,
    required this.disableAnimations,
    required this.onTap,
  });

  final String tag;
  final bool isSelected;
  final bool disableAnimations;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final duration =
        disableAnimations ? Duration.zero : const Duration(milliseconds: 220);

    return BouncyTap(
      onTap: onTap,
      child: AnimatedScale(
        scale: isSelected ? 1.05 : 1.0,
        duration: duration,
        curve: Curves.easeOutBack,
        child: AnimatedContainer(
          duration: duration,
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: isSelected
                ? palette.accentSoftFill
                : palette.elevatedSurface,
            borderRadius: BorderRadius.circular(100.r),
            border: Border.all(
              color: isSelected ? palette.accentBorder : palette.elevatedBorder,
              width: 1.w,
            ),
          ),
          child: Text(
            '#$tag',
            style: AppTextStyles.font12SemiBold.copyWith(
              color: isSelected ? palette.accentLight : palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
      ),
    );
  }
}
