import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/features/growth/data/models/growth_recommendation_model.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/library/data/mock_library_data.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/features/library/data/models/library_resource_model.dart';
import 'package:nivo/features/library/presentation/cubit/library_state.dart';

/// Local interactive cubit for Personal Library ("مكتبتي") filtering,
/// status cycling, adding resources, and undoable deletion.
class LibraryCubit extends Cubit<LibraryState> {
  LibraryCubit({bool isArabic = true})
      : super(LibraryState(items: MockLibraryData.initialItems(isArabic)));

  void selectStatusFilter(ResourceStatusFilter filter) {
    emit(state.copyWith(statusFilter: filter));
  }

  void toggleTagFilter(String tag) {
    final nextTag = state.selectedTag == tag ? null : tag;
    emit(state.copyWith(selectedTag: nextTag));
  }

  void selectAreaFilter(LifeAreaId? areaId) {
    emit(state.copyWith(selectedArea: areaId));
  }

  void clearAreaFilter() {
    emit(state.copyWith(selectedArea: null));
  }

  void resetFilters() {
    emit(
      state.copyWith(
        statusFilter: ResourceStatusFilter.all,
        selectedTag: null,
        selectedArea: null,
      ),
    );
  }

  void cycleStatus(String id) {
    final nextItems = [
      for (final item in state.items)
        if (item.id == id) item.copyWith(status: item.status.next) else item,
    ];
    emit(state.copyWith(items: nextItems));
  }

  static String? normalizeUrl(String? raw) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    final withScheme =
        (trimmed.startsWith('http://') || trimmed.startsWith('https://'))
            ? trimmed
            : 'https://$trimmed';
    final uri = Uri.tryParse(withScheme);
    if (uri == null || uri.host.isEmpty || !uri.host.contains('.')) {
      return null;
    }
    return withScheme;
  }

  static List<String> parseTags(String raw) {
    return raw
        .split(RegExp(r'[,،]'))
        .map((t) => t.trim().replaceFirst(RegExp(r'^#+'), ''))
        .where((t) => t.isNotEmpty)
        .toSet()
        .toList();
  }

  void addResource({
    required String title,
    String? url,
    String tagsRaw = '',
    String? note,
    required ResourceType type,
    LifeAreaId? areaId,
  }) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return;

    final trimmedNote = note?.trim();
    final item = LibraryResourceModel(
      id: 'lib_${DateTime.now().microsecondsSinceEpoch}',
      title: trimmedTitle,
      type: type,
      areaId: areaId,
      status: ResourceStatus.toExplore,
      tags: parseTags(tagsRaw),
      note: (trimmedNote == null || trimmedNote.isEmpty) ? null : trimmedNote,
      url: normalizeUrl(url),
    );
    emit(state.copyWith(items: [item, ...state.items]));
  }

  /// Saves a recommendation from Growth without creating duplicates.
  bool saveRecommendation(GrowthRecommendationModel rec, bool isArabic) {
    final title = rec.localizedTitle(isArabic);
    final alreadyExists = state.items.any((i) => i.title == title);
    if (alreadyExists) return false;

    final mappedType = switch (rec.kind) {
      GrowthRecKind.book => ResourceType.book,
      GrowthRecKind.article => ResourceType.article,
      GrowthRecKind.video => ResourceType.video,
      GrowthRecKind.habit => ResourceType.note,
      GrowthRecKind.technique => ResourceType.note,
    };

    final item = LibraryResourceModel(
      id: 'lib_rec_${rec.id}',
      title: title,
      type: mappedType,
      areaId: rec.areaId,
      status: ResourceStatus.toExplore,
      tags: rec.tags,
      note: rec.localizedHow(isArabic),
    );
    emit(state.copyWith(items: [item, ...state.items]));
    return true;
  }

  ({LibraryResourceModel item, int index})? deleteResource(String id) {
    final index = state.items.indexWhere((e) => e.id == id);
    if (index < 0) return null;
    final removed = state.items[index];
    final nextItems = List<LibraryResourceModel>.from(state.items)
      ..removeAt(index);
    emit(state.copyWith(items: nextItems));
    return (item: removed, index: index);
  }

  void restoreResource(LibraryResourceModel item, int index) {
    final nextItems = List<LibraryResourceModel>.from(state.items);
    final safeIndex = index.clamp(0, nextItems.length);
    nextItems.insert(safeIndex, item);
    emit(state.copyWith(items: nextItems));
  }

  void resetDemo(bool isArabic) {
    emit(LibraryState(items: MockLibraryData.initialItems(isArabic)));
  }
}
