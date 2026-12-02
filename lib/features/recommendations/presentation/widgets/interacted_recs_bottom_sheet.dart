import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/recommendations/data/mock_recommendations_data.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';
import 'package:nivo/features/recommendations/presentation/cubit/recommendations_cubit.dart';
import 'package:nivo/features/recommendations/presentation/cubit/recommendations_state.dart';
import 'package:nivo/generated/l10n.dart';

/// Draggable bottom sheet listing interacted recommendations (liked, done,
/// saved, skipped) with per-item Undo and full Reset controls.
class InteractedRecsBottomSheet extends StatelessWidget {
  const InteractedRecsBottomSheet({super.key});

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
        child: const InteractedRecsBottomSheet(),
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

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.65,
      minChildSize: 0.45,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return BlocBuilder<RecommendationsCubit, RecommendationsState>(
          builder: (context, state) {
            final cubit = context.read<RecommendationsCubit>();
            final entries = state.interactions.entries.toList().reversed.toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                12.h.ph,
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
                14.h.ph,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          s.recsInteractedSheetTitle,
                          style: AppTextStyles.font18Bold.copyWith(
                            color: palette.titleColor,
                            letterSpacing: isRtl ? 0 : null,
                          ),
                        ),
                      ),
                      if (entries.isNotEmpty)
                        BouncyTap(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            cubit.resetAll();
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 7.h,
                            ),
                            decoration: BoxDecoration(
                              color: palette.elevatedSurface,
                              borderRadius: BorderRadius.circular(100.r),
                              border: Border.all(
                                color: palette.elevatedBorder,
                                width: 1.w,
                              ),
                            ),
                            child: Text(
                              s.recsResetAllButton,
                              style: AppTextStyles.font12SemiBold.copyWith(
                                color: palette.warningColor,
                                letterSpacing: isRtl ? 0 : null,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                14.h.ph,
                Expanded(
                  child: ListView.separated(
                    controller: scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsetsDirectional.fromSTEB(
                      20.w,
                      0,
                      20.w,
                      20.h + bottomInset,
                    ),
                    itemCount: entries.length,
                    separatorBuilder: (_, _) => 10.h.ph,
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      final match = MockRecommendationsData.catalog
                          .where((r) => r.id == entry.key)
                          .firstOrNull;
                      if (match == null) return const SizedBox.shrink();

                      return Container(
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: palette.elevatedSurface,
                          borderRadius: BorderRadius.circular(14.r),
                          border: Border.all(
                            color: palette.elevatedBorder,
                            width: 1.w,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    match.title(isAr),
                                    style: AppTextStyles.font13Regular.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: palette.titleColor,
                                      letterSpacing: isRtl ? 0 : null,
                                    ),
                                  ),
                                  6.h.ph,
                                  NvioChip(
                                    label: entry.value.label(s),
                                    variant: entry.value.chipVariant,
                                    fontSize: 10.5.sp,
                                  ),
                                ],
                              ),
                            ),
                            8.w.pw,
                            BouncyTap(
                              onTap: () {
                                HapticFeedback.selectionClick();
                                cubit.undoInteraction(entry.key);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 11.w,
                                  vertical: 7.h,
                                ),
                                decoration: BoxDecoration(
                                  color: palette.cardBackground,
                                  borderRadius: BorderRadius.circular(100.r),
                                  border: Border.all(
                                    color: palette.cardBorder,
                                    width: 1.w,
                                  ),
                                ),
                                child: Text(
                                  s.libraryUndoAction,
                                  style: AppTextStyles.font12Bold.copyWith(
                                    color: palette.accentLight,
                                    letterSpacing: isRtl ? 0 : null,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
