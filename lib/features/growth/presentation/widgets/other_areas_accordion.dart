import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/presentation/widgets/life_area_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Expandable accordion tucking non-priority active life areas away smoothly
/// via [AnimatedSize].
class OtherAreasAccordion extends StatelessWidget {
  const OtherAreasAccordion({
    super.key,
    required this.areas,
    required this.isExpanded,
    required this.countForArea,
    required this.libraryCountForArea,
    required this.onToggleExpanded,
    required this.onDidItTap,
    required this.onOpenLibraryTap,
  });

  final List<LifeAreaId> areas;
  final bool isExpanded;
  final int Function(LifeAreaId id) countForArea;
  final int Function(LifeAreaId id) libraryCountForArea;
  final VoidCallback onToggleExpanded;
  final ValueChanged<LifeAreaId> onDidItTap;
  final ValueChanged<LifeAreaId> onOpenLibraryTap;

  @override
  Widget build(BuildContext context) {
    if (areas.isEmpty) return const SizedBox.shrink();

    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BouncyTap(
          onTap: onToggleExpanded,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
            decoration: BoxDecoration(
              color: palette.cardBackground,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: palette.cardBorder, width: 1.w),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    s.growthOtherAreasToggle(areas.length),
                    style: AppTextStyles.font14SemiBold.copyWith(
                      color: palette.titleColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: isExpanded ? 0.5 : 0.0,
                  duration: disableAnimations
                      ? Duration.zero
                      : const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  child: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 20.sp,
                    color: palette.mutedColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        AnimatedSize(
          duration: disableAnimations
              ? Duration.zero
              : const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          alignment: AlignmentDirectional.topCenter,
          child: isExpanded
              ? Padding(
                  padding: EdgeInsetsDirectional.only(top: 12.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (int i = 0; i < areas.length; i++) ...[
                        LifeAreaCard(
                          key: ValueKey<LifeAreaId>(areas[i]),
                          areaId: areas[i],
                          isPriority: false,
                          sevenDayCount: countForArea(areas[i]),
                          libraryCount: libraryCountForArea(areas[i]),
                          onDidItTap: () => onDidItTap(areas[i]),
                          onOpenLibraryTap: () => onOpenLibraryTap(areas[i]),
                        ),
                        if (i < areas.length - 1) 12.h.ph,
                      ],
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
