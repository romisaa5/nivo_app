import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/features/recommendations/data/mock_recommendations_data.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';
import 'package:nivo/features/recommendations/presentation/cubit/recommendations_cubit.dart';
import 'package:nivo/features/recommendations/presentation/cubit/recommendations_state.dart';
import 'package:nivo/generated/l10n.dart';

/// Modal bottom sheet for live-updating chosen study interests and optional
/// difficulty level inside [RecommendationsCubit].
class InterestsBottomSheet extends StatelessWidget {
  const InterestsBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    final cubit = context.read<RecommendationsCubit>();
    final palette = NvioPalette.of(context);

    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: palette.cardBackground,
      barrierColor: palette.sheetBackdrop,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: const InterestsBottomSheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return SafeArea(
      top: false,
      child: BlocBuilder<RecommendationsCubit, RecommendationsState>(
        builder: (context, state) {
          final cubit = context.read<RecommendationsCubit>();

          return Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              20.w,
              12.h,
              20.w,
              20.h + bottomInset,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: palette.sheetHandle,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                  ),
                ),
                16.h.ph,
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        s.recsInterestsSheetTitle,
                        style: AppTextStyles.font18Bold.copyWith(
                          color: palette.titleColor,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                    ),
                    BouncyTap(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 7.h,
                        ),
                        decoration: BoxDecoration(
                          color: palette.accentPrimary,
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        child: Text(
                          s.growthDoneButton,
                          style: AppTextStyles.font12Bold.copyWith(
                            color: palette.onAccent,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                16.h.ph,
                Text(
                  s.recsInterestsTopicsLabel,
                  style: AppTextStyles.font12SemiBold.copyWith(
                    color: palette.mutedColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                10.h.ph,
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    for (final topic in MockRecommendationsData.allTopics)
                      _SheetOptionChip(
                        label: topic.label(isAr),
                        isSelected: state.selectedInterests.contains(topic.id),
                        onTap: () {
                          HapticFeedback.selectionClick();
                          cubit.toggleInterest(topic.id);
                        },
                      ),
                  ],
                ),
                18.h.ph,
                Text(
                  s.recsInterestsLevelLabel,
                  style: AppTextStyles.font12SemiBold.copyWith(
                    color: palette.mutedColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
                10.h.ph,
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    for (final lvl in RecLevel.values)
                      _SheetOptionChip(
                        label: lvl.label(s),
                        isSelected: state.selectedLevel == lvl,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          cubit.selectLevel(lvl);
                        },
                      ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SheetOptionChip extends StatelessWidget {
  const _SheetOptionChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BouncyTap(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? palette.accentSoftFill : palette.elevatedSurface,
          borderRadius: BorderRadius.circular(100.r),
          border: Border.all(
            color: isSelected ? palette.accentBorder : palette.elevatedBorder,
            width: 1.w,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.font12SemiBold.copyWith(
            color: isSelected ? palette.accentLight : palette.bodyColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
      ),
    );
  }
}
