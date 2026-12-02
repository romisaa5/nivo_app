import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';
import 'package:nivo/features/recommendations/data/models/rich_recommendation_model.dart';
import 'package:nivo/features/recommendations/presentation/cubit/recommendations_cubit.dart';
import 'package:nivo/features/recommendations/presentation/cubit/recommendations_state.dart';
import 'package:nivo/features/recommendations/presentation/widgets/interacted_recs_bottom_sheet.dart';
import 'package:nivo/features/recommendations/presentation/widgets/interests_bottom_sheet.dart';
import 'package:nivo/features/recommendations/presentation/widgets/recs_app_bar.dart';
import 'package:nivo/features/recommendations/presentation/widgets/recs_category_filter_bar.dart';
import 'package:nivo/features/recommendations/presentation/widgets/recs_feed_section.dart';
import 'package:nivo/features/recommendations/presentation/widgets/recs_footer_nav.dart';
import 'package:nivo/features/recommendations/presentation/widgets/recs_how_it_works_sheet.dart';
import 'package:nivo/features/recommendations/presentation/widgets/recs_profile_summary_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Standalone Recommendations ("ترشيحاتي") screen featuring categorized filter
/// pills, profile signal summary, and interactive reaction cards with Undo.
class RecommendationsView extends StatelessWidget {
  const RecommendationsView({
    super.key,
    required this.sessionCount,
    this.todayScore,
    required this.onStartCheckIn,
    required this.onSaveToLibrary,
    required this.onOpenAnalytics,
    required this.onOpenGrowth,
  });

  final int sessionCount;
  final int? todayScore;
  final VoidCallback onStartCheckIn, onOpenAnalytics, onOpenGrowth;
  final ValueChanged<RichRecommendationModel> onSaveToLibrary;

  void _handleReaction(
    BuildContext context,
    RichRecommendationModel item,
    RecInteractionType action,
  ) {
    final cubit = context.read<RecommendationsCubit>()..react(item.id, action);
    if (action == RecInteractionType.saved) onSaveToLibrary(item);
    final s = S.of(context);
    final palette = NvioPalette.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final msg = switch (action) {
      RecInteractionType.liked => s.recsReactionSnackbarLiked,
      RecInteractionType.done => s.recsReactionSnackbarDone,
      RecInteractionType.saved => s.recsReactionSnackbarSaved,
      RecInteractionType.skipped => s.recsReactionSnackbarSkipped,
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: palette.elevatedSurface,
          duration: const Duration(seconds: 4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
            side: BorderSide(color: palette.elevatedBorder, width: 1.w),
          ),
          content: Text(
            msg,
            style: AppTextStyles.font13Regular.copyWith(
              color: palette.titleColor,
              letterSpacing: isRtl ? 0 : null,
            ),
          ),
          action: SnackBarAction(
            label: s.libraryUndoAction,
            textColor: palette.accentLight,
            onPressed: () => cubit.undoInteraction(item.id),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);

    return BlocBuilder<RecommendationsCubit, RecommendationsState>(
      builder: (context, state) {
        final cubit = context.read<RecommendationsCubit>();
        return Scaffold(
          backgroundColor: palette.scaffoldBackground,
          appBar: RecsAppBar(
            onInterestsTap: () => InterestsBottomSheet.show(context),
            onInfoTap: () => RecsHowItWorksSheet.show(context),
          ),
          body: SafeArea(
            top: false,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 28.h),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      RecsProfileSummaryCard(
                        sessionCount: sessionCount,
                        todayScore: todayScore,
                        selectedInterests: state.selectedInterests,
                        isExpanded: state.isProfileExpanded,
                        onToggleExpand: cubit.toggleProfileExpanded,
                        onStartCheckIn: onStartCheckIn,
                      ),
                      16.h.ph,
                      RecsCategoryFilterBar(
                        selectedFilter: state.selectedFilter,
                        onSelectFilter: cubit.selectFilter,
                      ),
                      16.h.ph,
                      RecsFeedSection(
                        items: state.displayedRecommendations,
                        selectedInterests: state.selectedInterests,
                        preferredLevel: state.selectedLevel,
                        remainingCount: state.remainingCount,
                        onReact: (item, act) =>
                            _handleReaction(context, item, act),
                        onShowMore: cubit.showMore,
                      ),
                      18.h.ph,
                      RecsFooterNav(
                        interactionCount: state.interactions.length,
                        onOpenInteractions: () =>
                            InteractedRecsBottomSheet.show(context),
                        onOpenAnalytics: onOpenAnalytics,
                        onOpenGrowth: onOpenGrowth,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
