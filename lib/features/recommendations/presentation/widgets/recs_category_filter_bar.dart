import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';
import 'package:nivo/generated/l10n.dart';

/// Horizontal scrollable category filter pills with distinct category accents.
class RecsCategoryFilterBar extends StatelessWidget {
  const RecsCategoryFilterBar({
    super.key,
    required this.selectedFilter,
    required this.onSelectFilter,
  });

  final RecFilterCategory selectedFilter;
  final ValueChanged<RecFilterCategory> onSelectFilter;

  Color _accentFor(RecFilterCategory filter, NvioPalette palette) {
    return switch (filter) {
      RecFilterCategory.all => palette.accentPrimary,
      RecFilterCategory.personalAction => palette.warningColor,
      RecFilterCategory.studyMethod => palette.accentPrimary,
      RecFilterCategory.educationalContent => palette.successColor,
      RecFilterCategory.growthArea => palette.infoColor,
    };
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          for (int i = 0; i < RecFilterCategory.values.length; i++) ...[
            _FilterPill(
              label: RecFilterCategory.values[i].label(s),
              accentColor: _accentFor(RecFilterCategory.values[i], palette),
              isSelected: RecFilterCategory.values[i] == selectedFilter,
              isRtl: isRtl,
              disableAnimations: disableAnimations,
              onTap: () {
                HapticFeedback.selectionClick();
                onSelectFilter(RecFilterCategory.values[i]);
              },
            ),
            if (i < RecFilterCategory.values.length - 1) 8.w.pw,
          ],
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.accentColor,
    required this.isSelected,
    required this.isRtl,
    required this.disableAnimations,
    required this.onTap,
  });

  final String label;
  final Color accentColor;
  final bool isSelected;
  final bool isRtl;
  final bool disableAnimations;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final duration =
        disableAnimations ? Duration.zero : const Duration(milliseconds: 220);

    return BouncyTap(
      onTap: onTap,
      child: AnimatedScale(
        scale: isSelected ? 1.04 : 1.0,
        duration: duration,
        curve: Curves.easeOutBack,
        child: AnimatedContainer(
          duration: duration,
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: isSelected
                ? accentColor.withValues(alpha: 0.16)
                : palette.cardBackground,
            borderRadius: BorderRadius.circular(100.r),
            border: Border.all(
              color: isSelected ? accentColor : palette.cardBorder,
              width: 1.1.w,
            ),
          ),
          child: Text(
            label,
            style: AppTextStyles.font12SemiBold.copyWith(
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
              color: isSelected ? palette.titleColor : palette.mutedColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
        ),
      ),
    );
  }
}
