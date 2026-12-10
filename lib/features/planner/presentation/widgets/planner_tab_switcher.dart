import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';
import 'package:nivo/generated/l10n.dart';

/// Sliding pill switcher toggling between `خطتي` (My Plan) and `مواعيد مهمة`
/// (Deadlines).
class PlannerTabSwitcher extends StatelessWidget {
  const PlannerTabSwitcher({
    super.key,
    required this.activeTab,
    required this.onTabSelected,
  });

  final PlannerSubTab activeTab;
  final ValueChanged<PlannerSubTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final activeIndex = activeTab == PlannerSubTab.myPlan ? 0 : 1;

    return Container(
      height: 44.h,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: palette.cardBackground,
        borderRadius: BorderRadius.circular(100.r),
        border: Border.all(color: palette.cardBorder, width: 1.w),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final slotWidth = constraints.maxWidth / 2;

          return Stack(
            children: [
              AnimatedPositionedDirectional(
                duration: disableAnimations
                    ? Duration.zero
                    : const Duration(milliseconds: 340),
                curve: Curves.easeOutBack,
                start: activeIndex * slotWidth,
                top: 0,
                bottom: 0,
                width: slotWidth,
                child: Container(
                  decoration: BoxDecoration(
                    color: palette.accentPrimary,
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                ),
              ),
              Row(
                children: [
                  _SubTabOption(
                    label: s.plannerTabMyPlan,
                    isSelected: activeIndex == 0,
                    isRtl: isRtl,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onTabSelected(PlannerSubTab.myPlan);
                    },
                  ),
                  _SubTabOption(
                    label: s.plannerTabDeadlines,
                    isSelected: activeIndex == 1,
                    isRtl: isRtl,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onTabSelected(PlannerSubTab.deadlines);
                    },
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SubTabOption extends StatelessWidget {
  const _SubTabOption({
    required this.label,
    required this.isSelected,
    required this.isRtl,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final bool isRtl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.font13Regular.copyWith(
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
              color: isSelected ? palette.onAccent : palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
      ),
    );
  }
}
