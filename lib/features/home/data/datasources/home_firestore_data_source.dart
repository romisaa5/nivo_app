import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:nivo/core/firebase/firestore_paths.dart';
import 'package:nivo/core/firebase/firestore_service.dart';
import 'package:nivo/features/home/data/models/daily_check_in_model.dart';

/// Snapshot loaded from today's `daily_checkins/{yyyy-MM-dd}` document.
class TodayCheckInSnapshot {
  const TodayCheckInSnapshot({
    this.mood,
    this.energy,
    this.mentalLoad,
    this.focusLevel = 3,
    this.checkIn,
  });

  final int? mood;
  final int? energy;
  final int? mentalLoad;
  final int focusLevel;
  final DailyCheckInModel? checkIn;
}

/// Firestore data source handling `users/{uid}/daily_checkins/{yyyy-MM-dd}`.
class HomeFirestoreDataSource {
  const HomeFirestoreDataSource(this._firestore);

  final FirestoreService _firestore;

  static String dateKeyFor(DateTime date) =>
      DateFormat('yyyy-MM-dd', 'en').format(date);

  String get _todayKey => dateKeyFor(DateTime.now());

  Future<TodayCheckInSnapshot> loadTodayCheckIn() async {
    final data = await _firestore.getSubDoc(
      FirestorePaths.dailyCheckins,
      _todayKey,
    );
    if (data == null) return const TodayCheckInSnapshot();

    final mood = (data['mood'] as num?)?.toInt();
    final energy = (data['energy'] as num?)?.toInt();
    final mentalLoad = (data['mentalLoad'] as num?)?.toInt();
    final focus = ((data['focusLevel'] as num?)?.toInt() ?? 3).clamp(1, 5);
    final model = DailyCheckInModel.fromFirestoreJson(data);

    return TodayCheckInSnapshot(
      mood: mood,
      energy: energy,
      mentalLoad: mentalLoad,
      focusLevel: model?.focusLevel ?? focus,
      checkIn: model,
    );
  }

  Future<void> saveDailyCheckInPrediction(DailyCheckInModel model) async {
    final key = _todayKey;
    await _firestore.setSubDoc(
      FirestorePaths.dailyCheckins,
      key,
      {
        ...model.toFirestoreJson(),
        'dateKey': key,
        'updatedAt': FieldValue.serverTimestamp(),
      },
    );
  }

  Future<void> saveDailyMoodState({
    int? mood,
    int? energy,
    int? mentalLoad,
    int? focusLevel,
  }) async {
    final key = _todayKey;
    await _firestore.setSubDoc(
      FirestorePaths.dailyCheckins,
      key,
      {
        'dateKey': key,
        'mood': ?mood,
        'energy': ?energy,
        'mentalLoad': ?mentalLoad,
        'focusLevel': ?focusLevel,
        'updatedAt': FieldValue.serverTimestamp(),
      },
    );
  }

  Future<List<Map<String, dynamic>>> loadRecentCheckIns({int limit = 30}) async {
    final docs = await _firestore.getSubcollection(
      FirestorePaths.dailyCheckins,
      orderBy: 'dateKey',
      descending: true,
      limit: limit,
    );
    return docs.map((d) => {'id': d.id, ...d.data()}).toList();
  }
}
