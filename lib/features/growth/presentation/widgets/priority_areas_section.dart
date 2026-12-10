import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/presentation/widgets/life_area_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Displays starred priority life areas first, or a gentle prompt when none
/// are starred yet.
class PriorityAreasSection extends StatelessWidget {
  const PriorityAreasSection({
    super.key,
    required this.priorities,
    required this.hasAnyActiveAreas,
    required this.countForArea,
    required this.libraryCountForArea,
    required this.onDidItTap,
    required this.onOpenLibraryTap,
    required this.onEditAreasTap,
  });

  final List<LifeAreaId> priorities;
  final bool hasAnyActiveAreas;
  final int Function(LifeAreaId id) countForArea;
  final int Function(LifeAreaId id) libraryCountForArea;
  final ValueChanged<LifeAreaId> onDidItTap;
  final ValueChanged<LifeAreaId> onOpenLibraryTap;
  final VoidCallback onEditAreasTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          s.growthPrioritiesSectionTitle,
          style: AppTextStyles.font16Bold.copyWith(
            color: palette.titleColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        10.h.ph,
        if (priorities.isEmpty)
          NvioCard(
            style: NvioCardStyle.dashed,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  s.growthNoPrioritiesTitle,
                  style: AppTextStyles.font14Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                6.h.ph,
                Text(
                  hasAnyActiveAreas
                      ? s.growthNoPrioritiesSubtitle
                      : s.growthNoActiveAreasSubtitle,
                  style: AppTextStyles.font13Regular.copyWith(
                    color: palette.mutedColor,
                    height: 1.5,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                12.h.ph,
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: BouncyTap(
                    onTap: onEditAreasTap,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: palette.accentSoftFill,
                        borderRadius: BorderRadius.circular(100.r),
                        border: Border.all(
                          color: palette.accentBorder,
                          width: 1.w,
                        ),
                      ),
                      child: Text(
                        s.growthEditAreasButton,
                        style: AppTextStyles.font12Bold.copyWith(
                          color: palette.accentLight,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          for (int i = 0; i < priorities.length; i++) ...[
            StaggeredSpringEntrance(
              index: i,
              child: LifeAreaCard(
                key: ValueKey<LifeAreaId>(priorities[i]),
                areaId: priorities[i],
                isPriority: true,
                sevenDayCount: countForArea(priorities[i]),
                libraryCount: libraryCountForArea(priorities[i]),
                onDidItTap: () => onDidItTap(priorities[i]),
                onOpenLibraryTap: () => onOpenLibraryTap(priorities[i]),
              ),
            ),
            if (i < priorities.length - 1) 12.h.ph,
          ],
      ],
    );
  }
}
