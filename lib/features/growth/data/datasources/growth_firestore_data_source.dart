import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nivo/core/firebase/firestore_paths.dart';
import 'package:nivo/core/firebase/firestore_service.dart';
import 'package:nivo/features/growth/data/mock_growth_data.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/data/models/mood_day_entry.dart';
import 'package:nivo/features/growth/data/models/reflection_note_model.dart';
import 'package:nivo/features/home/data/datasources/home_firestore_data_source.dart';

/// Firestore data source handling Growth areas/priorities on `users/{uid}`,
/// `reflections/{noteId}`, `area_completions/{logId}`, and 7-day mood logs
/// from `daily_checkins`.
class GrowthFirestoreDataSource {
  const GrowthFirestoreDataSource(this._firestore);

  final FirestoreService _firestore;

  static LifeAreaId? _parseArea(String? key) {
    if (key == null) return null;
    for (final id in LifeAreaId.values) {
      if (id.name == key) return id;
    }
    return null;
  }

  Future<({Set<LifeAreaId> activeAreas, List<LifeAreaId> priorities})>
      fetchAreaSettings() async {
    final doc = await _firestore.getUserDoc();
    if (doc == null) {
      return (
        activeAreas: MockGrowthData.defaultActiveAreas,
        priorities: MockGrowthData.defaultPriorities,
      );
    }

    final rawActive = doc['activeAreas'];
    final activeAreas = rawActive is List
        ? rawActive
            .map((e) => _parseArea(e.toString()))
            .whereType<LifeAreaId>()
            .toSet()
        : Set<LifeAreaId>.from(MockGrowthData.defaultActiveAreas);

    final rawPrios = doc['priorities'];
    final priorities = rawPrios is List
        ? rawPrios
            .map((e) => _parseArea(e.toString()))
            .whereType<LifeAreaId>()
            .take(2)
            .toList()
        : List<LifeAreaId>.from(MockGrowthData.defaultPriorities);

    return (activeAreas: activeAreas, priorities: priorities);
  }

  Future<void> saveAreaSettings({
    required Set<LifeAreaId> activeAreas,
    required List<LifeAreaId> priorities,
  }) async {
    await _firestore.setUserDoc({
      'activeAreas': activeAreas.map((e) => e.name).toList(),
      'priorities': priorities.map((e) => e.name).toList(),
    });
  }

  Future<Map<LifeAreaId, List<DateTime>>> fetchCompletions() async {
    final docs = await _firestore.getSubcollection(
      FirestorePaths.areaCompletions,
      orderBy: 'completedAt',
      descending: true,
      limit: 120,
    );
    final result = <LifeAreaId, List<DateTime>>{};
    for (final d in docs) {
      final data = d.data();
      final id = _parseArea(data['areaKey']?.toString());
      if (id == null) continue;
      final ts = data['completedAt'];
      final dt = ts is Timestamp ? ts.toDate() : DateTime.now();
      result.putIfAbsent(id, () => []).add(dt);
    }
    return result;
  }

  Future<void> recordCompletion(LifeAreaId areaId, DateTime timestamp) async {
    final docId = 'ac_${timestamp.microsecondsSinceEpoch}';
    await _firestore.setSubDoc(
      FirestorePaths.areaCompletions,
      docId,
      {
        'areaKey': areaId.name,
        'completedAt': Timestamp.fromDate(timestamp),
      },
    );
  }

  Future<List<ReflectionNoteModel>> fetchReflections() async {
    final docs = await _firestore.getSubcollection(
      FirestorePaths.reflections,
      orderBy: 'createdAt',
      descending: true,
      limit: 30,
    );
    return docs
        .map((d) => ReflectionNoteModel.fromFirestoreDoc(d.id, d.data()))
        .toList();
  }

  Future<void> saveReflection(ReflectionNoteModel note) async {
    await _firestore.setSubDoc(
      FirestorePaths.reflections,
      note.id,
      note.toFirestoreJson(),
    );
  }

  Future<void> deleteReflection(String id) async {
    await _firestore.deleteSubDoc(FirestorePaths.reflections, id);
  }

  Future<List<MoodDayEntry>> fetchSevenDayMoodHistory() async {
    final docs = await _firestore.getSubcollection(
      FirestorePaths.dailyCheckins,
      orderBy: 'dateKey',
      descending: true,
      limit: 14,
    );
    final byDateKey = <String, Map<String, dynamic>>{};
    for (final d in docs) {
      final data = d.data();
      final key = data['dateKey']?.toString() ?? d.id;
      byDateKey[key] = data;
    }

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return List.generate(7, (idx) {
      final day = today.subtract(Duration(days: 6 - idx));
      final key = HomeFirestoreDataSource.dateKeyFor(day);
      final data = byDateKey[key];
      if (data == null) return MoodDayEntry(date: day);
      return MoodDayEntry(
        date: day,
        mood: (data['mood'] as num?)?.toInt(),
        energy: (data['energy'] as num?)?.toInt(),
        stress: (data['stress'] as num?)?.toInt(),
        mentalLoad: (data['mentalLoad'] as num?)?.toInt(),
      );
    });
  }
}
