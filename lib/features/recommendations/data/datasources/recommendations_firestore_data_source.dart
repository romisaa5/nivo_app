import 'package:nivo/core/firebase/firestore_service.dart';
import 'package:nivo/features/recommendations/data/mock_recommendations_data.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';

/// Firestore data source managing `recPreferences` (`interests`, `level`,
/// `feedbackMap`) on `users/{uid}`.
class RecommendationsFirestoreDataSource {
  const RecommendationsFirestoreDataSource(this._firestore);

  final FirestoreService _firestore;

  static RecLevel? _parseLevel(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    for (final lvl in RecLevel.values) {
      if (lvl.name == raw) return lvl;
    }
    return null;
  }

  static RecInteractionType? _parseInteraction(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    for (final t in RecInteractionType.values) {
      if (t.name == raw) return t;
    }
    return null;
  }

  Future<
      ({
        Set<String> interests,
        RecLevel? level,
        Map<String, RecInteractionType> interactions,
      })> fetchPreferences() async {
    final doc = await _firestore.getUserDoc();
    final prefs = doc?['recPreferences'];
    if (prefs is! Map<String, dynamic>) {
      return (
        interests: Set<String>.from(MockRecommendationsData.defaultInterests),
        level: null,
        interactions: const <String, RecInteractionType>{},
      );
    }

    final rawInterests = prefs['interests'];
    final interests = rawInterests is List
        ? rawInterests.map((e) => e.toString()).where((e) => e.isNotEmpty).toSet()
        : Set<String>.from(MockRecommendationsData.defaultInterests);

    final level = _parseLevel(prefs['level']?.toString());

    final rawFeedback = prefs['feedbackMap'];
    final interactions = <String, RecInteractionType>{};
    if (rawFeedback is Map) {
      for (final entry in rawFeedback.entries) {
        final parsed = _parseInteraction(entry.value?.toString());
        if (parsed != null) {
          interactions[entry.key.toString()] = parsed;
        }
      }
    }

    return (
      interests: interests,
      level: level,
      interactions: interactions,
    );
  }

  Future<void> savePreferences({
    required Set<String> interests,
    required RecLevel? level,
    required Map<String, RecInteractionType> interactions,
  }) async {
    await _firestore.setUserDoc({
      'recPreferences': {
        'interests': interests.toList(),
        'level': level?.name,
        'feedbackMap': {
          for (final entry in interactions.entries) entry.key: entry.value.name,
        },
      },
    });
  }
}
