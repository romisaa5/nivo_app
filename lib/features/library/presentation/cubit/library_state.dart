import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/features/library/data/models/library_resource_model.dart';

/// Immutable UI state for the Personal Library ("مكتبتي") feature.
class LibraryState {
  const LibraryState({
    required this.items,
    this.statusFilter = ResourceStatusFilter.all,
    this.selectedTag,
    this.selectedArea,
  });

  final List<LibraryResourceModel> items;
  final ResourceStatusFilter statusFilter;
  final String? selectedTag;
  final LifeAreaId? selectedArea;

  static const _sentinel = Object();

  List<String> get availableTags {
    final seen = <String>{};
    final result = <String>[];
    for (final item in items) {
      for (final tag in item.tags) {
        if (seen.add(tag)) result.add(tag);
      }
    }
    return result;
  }

  List<LibraryResourceModel> get filteredItems {
    return items.where((item) {
      final matchesStatus = switch (statusFilter) {
        ResourceStatusFilter.all => true,
        ResourceStatusFilter.toExplore =>
          item.status == ResourceStatus.toExplore,
        ResourceStatusFilter.inProgress =>
          item.status == ResourceStatus.inProgress,
        ResourceStatusFilter.done => item.status == ResourceStatus.done,
      };
      if (!matchesStatus) return false;

      if (selectedArea != null && item.areaId != selectedArea) {
        return false;
      }

      if (selectedTag != null && !item.tags.contains(selectedTag)) {
        return false;
      }

      return true;
    }).toList();
  }

  int countForArea(LifeAreaId areaId) =>
      items.where((item) => item.areaId == areaId).length;

  LibraryState copyWith({
    List<LibraryResourceModel>? items,
    ResourceStatusFilter? statusFilter,
    Object? selectedTag = _sentinel,
    Object? selectedArea = _sentinel,
  }) {
    return LibraryState(
      items: items ?? this.items,
      statusFilter: statusFilter ?? this.statusFilter,
      selectedTag: identical(selectedTag, _sentinel)
          ? this.selectedTag
          : selectedTag as String?,
      selectedArea: identical(selectedArea, _sentinel)
          ? this.selectedArea
          : selectedArea as LifeAreaId?,
    );
  }
}
