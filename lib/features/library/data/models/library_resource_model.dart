import 'package:cloud_firestore/cloud_firestore.dart';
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

  static ResourceType _parseType(String? raw) {
    if (raw == null || raw.isEmpty) return ResourceType.note;
    for (final t in ResourceType.values) {
      if (t.name == raw) return t;
    }
    return ResourceType.note;
  }

  static LifeAreaId? _parseArea(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    for (final id in LifeAreaId.values) {
      if (id.name == raw) return id;
    }
    return null;
  }

  static ResourceStatus _parseStatus(dynamic raw) {
    if (raw is int) {
      final safe = raw.clamp(0, ResourceStatus.values.length - 1);
      return ResourceStatus.values[safe];
    }
    if (raw is num) {
      final safe = raw.toInt().clamp(0, ResourceStatus.values.length - 1);
      return ResourceStatus.values[safe];
    }
    if (raw is String) {
      for (final s in ResourceStatus.values) {
        if (s.name == raw) return s;
      }
    }
    return ResourceStatus.toExplore;
  }

  Map<String, dynamic> toFirestoreJson() {
    return {
      'title': title,
      'type': type.name,
      'area': ?areaId?.name,
      'tags': tags,
      'note': ?note,
      'link': ?url,
      'status': status.index,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  static LibraryResourceModel fromFirestoreDoc(
    String id,
    Map<String, dynamic> data,
  ) {
    final rawTags = data['tags'];
    final tags = rawTags is List
        ? rawTags.map((e) => e.toString()).where((e) => e.isNotEmpty).toList()
        : const <String>[];
    final rawNote = data['note']?.toString().trim();
    final rawLink = (data['link'] ?? data['url'])?.toString().trim();

    return LibraryResourceModel(
      id: id,
      title: data['title']?.toString() ?? '',
      type: _parseType(data['type']?.toString()),
      areaId: _parseArea(data['area']?.toString()),
      status: _parseStatus(data['status']),
      tags: tags,
      note: (rawNote == null || rawNote.isEmpty) ? null : rawNote,
      url: (rawLink == null || rawLink.isEmpty) ? null : rawLink,
      isSample: false,
    );
  }
}
