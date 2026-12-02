import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';

/// Saved resource card model inside the Personal Library ("مكتبتي") feature.
class LibraryResourceModel {
  const LibraryResourceModel({
    required this.id,
    required this.title,
    required this.type,
    this.areaId,
    this.status = ResourceStatus.toExplore,
    this.tags = const [],
    this.note,
    this.url,
    this.isSample = false,
  });

  final String id;
  final String title;
  final ResourceType type;
  final LifeAreaId? areaId;
  final ResourceStatus status;
  final List<String> tags;
  final String? note;
  final String? url;
  final bool isSample;

  LibraryResourceModel copyWith({
    ResourceStatus? status,
  }) {
    return LibraryResourceModel(
      id: id,
      title: title,
      type: type,
      areaId: areaId,
      status: status ?? this.status,
      tags: tags,
      note: note,
      url: url,
      isSample: isSample,
    );
  }
}
