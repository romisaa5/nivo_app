import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/growth/data/models/growth_recommendation_model.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_cubit.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_state.dart';
import 'package:nivo/features/growth/presentation/widgets/growth_recs_card.dart';
import 'package:nivo/features/growth/presentation/widgets/manage_areas_bottom_sheet.dart';
import 'package:nivo/features/growth/presentation/widgets/other_areas_accordion.dart';
import 'package:nivo/features/growth/presentation/widgets/priority_areas_section.dart';
import 'package:nivo/generated/l10n.dart';

/// Tab 1 ("مجالاتي") body composing priority areas, expandable other areas,
/// and up to 2 tailored recommendations.
class GrowthAreasTab extends StatelessWidget {
  const GrowthAreasTab({
    super.key,
    required this.state,
    required this.cubit,
    required this.libraryCountForArea,
    required this.onOpenLibraryByArea,
    required this.onSaveRecToLibrary,
    required this.onOpenAllRecs,
    required this.onOpenAnalytics,
  });

  final GrowthState state;
  final GrowthCubit cubit;
  final int Function(LifeAreaId id) libraryCountForArea;
  final ValueChanged<LifeAreaId> onOpenLibraryByArea;
  final bool Function(GrowthRecommendationModel rec) onSaveRecToLibrary;
  final VoidCallback onOpenAllRecs;
  final VoidCallback onOpenAnalytics;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PriorityAreasSection(
          priorities: state.priorityAreas,
          hasAnyActiveAreas: state.activeAreas.isNotEmpty,
          countForArea: state.countLastSevenDays,
          libraryCountForArea: libraryCountForArea,
          onDidItTap: (id) {
            cubit.recordCompletion(id);
            AppSnackBar.showSuccess(context, s.growthIDidItSnackbar);
          },
          onOpenLibraryTap: onOpenLibraryByArea,
          onEditAreasTap: () => ManageAreasBottomSheet.show(context),
        ),
        14.h.ph,
        OtherAreasAccordion(
          areas: state.otherActiveAreas,
          isExpanded: state.isOtherAreasExpanded,
          countForArea: state.countLastSevenDays,
          libraryCountForArea: libraryCountForArea,
          onToggleExpanded: cubit.toggleOtherAreasExpanded,
          onDidItTap: (id) {
            cubit.recordCompletion(id);
            AppSnackBar.showSuccess(context, s.growthIDidItSnackbar);
          },
          onOpenLibraryTap: onOpenLibraryByArea,
        ),
        if (state.otherActiveAreas.isNotEmpty) 16.h.ph,
        StaggeredSpringEntrance(
          index: 2,
          child: GrowthRecsCard(
            recommendations: state.visibleRecommendations,
            savedIds: state.savedRecIds,
            helpfulIds: state.helpfulRecIds,
            onSaveTap: (rec) {
              cubit.markRecommendationSaved(rec.id);
              final added = onSaveRecToLibrary(rec);
              AppSnackBar.showSuccess(
                context,
                added
                    ? s.homeRecSavedFeedback
                    : s.growthRecAlreadySavedSnackbar,
              );
            },
            onHelpfulTap: (rec) {
              cubit.markRecommendationHelpful(rec.id);
              AppSnackBar.showSuccess(context, s.homeRecHelpfulFeedback);
            },
            onDismissTap: (rec) => cubit.dismissRecommendation(rec.id),
            onAllRecsTap: onOpenAllRecs,
            onAnalyticsTap: onOpenAnalytics,
          ),
        ),
      ],
    );
  }
}
