import 'package:nivo/features/growth/data/datasources/growth_firestore_data_source.dart';
import 'package:nivo/features/growth/data/mock_growth_data.dart';
import 'package:nivo/features/growth/data/models/life_area_model.dart';
import 'package:nivo/features/growth/data/models/mood_day_entry.dart';
import 'package:nivo/features/growth/data/models/reflection_note_model.dart';

/// Repository backing Growth areas, priorities, 7-day completions,
/// mood history, and reflections in Cloud Firestore.
class GrowthRepo {
  const GrowthRepo(this._dataSource);

  final GrowthFirestoreDataSource _dataSource;

  Future<
      ({
        Set<LifeAreaId> activeAreas,
        List<LifeAreaId> priorities,
        Map<LifeAreaId, List<DateTime>> completions,
        List<MoodDayEntry> moodHistory,
        List<ReflectionNoteModel> reflections,
      })> loadAll() async {
    try {
      final settingsF = _dataSource.fetchAreaSettings();
      final completionsF = _dataSource.fetchCompletions();
      final moodF = _dataSource.fetchSevenDayMoodHistory();
      final reflectionsF = _dataSource.fetchReflections();

      final settings = await settingsF;
      final completions = await completionsF;
      final mood = await moodF;
      final reflections = await reflectionsF;

      return (
        activeAreas: settings.activeAreas,
        priorities: settings.priorities,
        completions: completions,
        moodHistory: mood,
        reflections: reflections,
      );
    } catch (_) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      return (
        activeAreas: MockGrowthData.defaultActiveAreas,
        priorities: MockGrowthData.defaultPriorities,
        completions: <LifeAreaId, List<DateTime>>{},
        moodHistory: List.generate(
          7,
          (i) => MoodDayEntry(date: today.subtract(Duration(days: 6 - i))),
        ),
        reflections: const <ReflectionNoteModel>[],
      );
    }
  }

  Future<void> saveAreaSettings({
    required Set<LifeAreaId> activeAreas,
    required List<LifeAreaId> priorities,
  }) async {
    try {
      await _dataSource.saveAreaSettings(
        activeAreas: activeAreas,
        priorities: priorities,
      );
    } catch (_) {}
  }

  Future<void> recordCompletion(LifeAreaId areaId, DateTime when) async {
    try {
      await _dataSource.recordCompletion(areaId, when);
    } catch (_) {}
  }

  Future<void> saveReflection(ReflectionNoteModel note) async {
    try {
      await _dataSource.saveReflection(note);
    } catch (_) {}
  }

  Future<void> deleteReflection(String id) async {
    try {
      await _dataSource.deleteReflection(id);
    } catch (_) {}
  }
}
