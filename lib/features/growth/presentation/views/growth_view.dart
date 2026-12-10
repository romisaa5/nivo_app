import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/features/growth/data/models/growth_recommendation_model.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_cubit.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_state.dart';
import 'package:nivo/features/growth/presentation/widgets/growth_areas_tab.dart';
import 'package:nivo/features/growth/presentation/widgets/growth_header.dart';
import 'package:nivo/features/growth/presentation/widgets/growth_mood_tab.dart';
import 'package:nivo/features/growth/presentation/widgets/manage_areas_bottom_sheet.dart';

/// Calm Growth ("رحلتي") tab with sliding sub-tabs for Life Areas and
/// Mood & Personal Reflections.
class GrowthView extends StatelessWidget {
  const GrowthView({
    super.key,
    required this.libraryCountForArea,
    required this.onOpenLibraryByArea,
    required this.onSaveRecToLibrary,
    required this.onOpenAllRecs,
    required this.onOpenAnalytics,
  });

  final int Function(LifeAreaId id) libraryCountForArea;
  final ValueChanged<LifeAreaId> onOpenLibraryByArea;
  final bool Function(GrowthRecommendationModel rec) onSaveRecToLibrary;
  final VoidCallback onOpenAllRecs;
  final VoidCallback onOpenAnalytics;

  @override
  Widget build(BuildContext context) {
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BlocBuilder<GrowthCubit, GrowthState>(
      builder: (context, state) {
        final cubit = context.read<GrowthCubit>();

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 14.h, 16.w, 28.h),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GrowthHeader(
                    activeTab: state.activeTab,
                    onTabSelected: cubit.selectTab,
                    onEditAreasTap: () => ManageAreasBottomSheet.show(context),
                  ),
                  18.h.ph,
                  AnimatedSwitcher(
                    duration: disableAnimations
                        ? Duration.zero
                        : const Duration(milliseconds: 280),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: Offset(isRtl ? -0.04 : 0.04, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    ),
                    child: state.activeTab == GrowthTab.myAreas
                        ? GrowthAreasTab(
                            key: const ValueKey('growth_areas_tab'),
                            state: state,
                            cubit: cubit,
                            libraryCountForArea: libraryCountForArea,
                            onOpenLibraryByArea: onOpenLibraryByArea,
                            onSaveRecToLibrary: onSaveRecToLibrary,
                            onOpenAllRecs: onOpenAllRecs,
                            onOpenAnalytics: onOpenAnalytics,
                          )
                        : GrowthMoodTab(
                            key: const ValueKey('growth_mood_tab'),
                            state: state,
                            cubit: cubit,
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
