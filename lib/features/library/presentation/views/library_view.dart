import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/features/library/presentation/cubit/library_cubit.dart';
import 'package:nivo/features/library/presentation/cubit/library_state.dart';
import 'package:nivo/features/library/presentation/widgets/add_resource_bottom_sheet.dart';
import 'package:nivo/features/library/presentation/widgets/library_empty_state.dart';
import 'package:nivo/features/library/presentation/widgets/library_filter_bar.dart';
import 'package:nivo/features/library/presentation/widgets/library_header.dart';
import 'package:nivo/features/library/presentation/widgets/library_resource_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Calm Personal Library ("مكتبتي") tab dedicated to browsing, filtering,
/// cycling exploration status, and adding saved resources via modal sheet.
class LibraryView extends StatelessWidget {
  const LibraryView({super.key});

  void _handleDelete(BuildContext context, String id, String title) {
    final cubit = context.read<LibraryCubit>();
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final deleted = cubit.deleteResource(id);
    if (deleted == null) return;

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: palette.elevatedSurface,
        duration: const Duration(seconds: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
          side: BorderSide(color: palette.elevatedBorder, width: 1.w),
        ),
        content: Text(
          s.libraryDeletedSnackbar(title),
          style: AppTextStyles.font13Regular.copyWith(
            color: palette.titleColor,
            letterSpacing: isRtl ? 0 : null,
          ),
        ),
        action: SnackBarAction(
          label: s.libraryUndoAction,
          textColor: palette.accentLight,
          onPressed: () => cubit.restoreResource(deleted.item, deleted.index),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return BlocBuilder<LibraryCubit, LibraryState>(
      builder: (context, state) {
        final cubit = context.read<LibraryCubit>();
        final filtered = state.filteredItems;
        final hasFilters = state.statusFilter != ResourceStatusFilter.all ||
            state.selectedTag != null ||
            state.selectedArea != null;
        final filterKey =
            '${state.statusFilter.name}_${state.selectedTag}_${state.selectedArea?.name}_${filtered.length}';

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 14.h, 16.w, 28.h),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LibraryHeader(
                    onAddTap: () => AddResourceBottomSheet.show(context),
                  ),
                  16.h.ph,
                  LibraryFilterBar(
                    statusFilter: state.statusFilter,
                    availableTags: state.availableTags,
                    selectedTag: state.selectedTag,
                    selectedArea: state.selectedArea,
                    onStatusSelected: cubit.selectStatusFilter,
                    onTagTapped: cubit.toggleTagFilter,
                    onClearArea: cubit.clearAreaFilter,
                  ),
                  16.h.ph,
                  AnimatedSwitcher(
                    duration: disableAnimations
                        ? Duration.zero
                        : const Duration(milliseconds: 250),
                    switchInCurve: Curves.easeOutCubic,
                    child: filtered.isEmpty
                        ? LibraryEmptyState(
                            key: const ValueKey('library_empty'),
                            hasActiveFilters: hasFilters,
                            onResetFilters: cubit.resetFilters,
                            onAddTap: () =>
                                AddResourceBottomSheet.show(context),
                          )
                        : Column(
                            key: ValueKey<String>(filterKey),
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              for (int i = 0; i < filtered.length; i++) ...[
                                StaggeredSpringEntrance(
                                  index: i,
                                  child: LibraryResourceCard(
                                    key: ValueKey<String>(filtered[i].id),
                                    item: filtered[i],
                                    onCycleStatus: () =>
                                        cubit.cycleStatus(filtered[i].id),
                                    onDelete: () => _handleDelete(
                                      context,
                                      filtered[i].id,
                                      filtered[i].title,
                                    ),
                                    onTagTap: cubit.toggleTagFilter,
                                  ),
                                ),
                                if (i < filtered.length - 1) 12.h.ph,
                              ],
                            ],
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
