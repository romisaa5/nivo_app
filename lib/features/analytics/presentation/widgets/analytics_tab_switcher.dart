import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/features/analytics/data/models/analytics_models.dart';
import 'package:nivo/generated/l10n.dart';

/// 4-tab sliding pill segmented switcher (`الاتجاه` | `الوقت` | `المدة` | `التركيز`).
class AnalyticsTabSwitcher extends StatelessWidget {
  const AnalyticsTabSwitcher({
    super.key,
    required this.activeTab,
    required this.onTabSelected,
  });

  final AnalyticsTab activeTab;
  final ValueChanged<AnalyticsTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final tabs = [
      (tab: AnalyticsTab.trend, label: s.analyticsTabTrend),
      (tab: AnalyticsTab.time, label: s.analyticsTabTime),
      (tab: AnalyticsTab.dur, label: s.analyticsTabDuration),
      (tab: AnalyticsTab.fac, label: s.analyticsTabFocus),
    ];
    final activeIndex = tabs.indexWhere((t) => t.tab == activeTab).clamp(0, 3);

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
          final slotWidth = constraints.maxWidth / tabs.length;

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
                  for (final item in tabs)
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onTabSelected(item.tab);
                        },
                        child: Center(
                          child: Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.font12SemiBold.copyWith(
                              fontWeight: item.tab == activeTab
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                              color: item.tab == activeTab
                                  ? palette.onAccent
                                  : palette.mutedColor,
                              letterSpacing: isRtl ? 0 : null,
                            ),
                          ),
                        ),
                      ),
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
