import 'package:nivo/features/recommendations/data/datasources/recommendations_firestore_data_source.dart';
import 'package:nivo/features/recommendations/data/mock_recommendations_data.dart';
import 'package:nivo/features/recommendations/data/models/recommendation_enums.dart';

/// Repository backing user Recommendation interests, difficulty level, and
/// feedback history (`liked`/`done`/`saved`/`skipped`) in Cloud Firestore.
class RecommendationsRepo {
  const RecommendationsRepo(this._dataSource);

  final RecommendationsFirestoreDataSource _dataSource;

  Future<
      ({
        Set<String> interests,
        RecLevel? level,
        Map<String, RecInteractionType> interactions,
      })> loadPreferences() async {
    try {
      return await _dataSource.fetchPreferences();
    } catch (_) {
      return (
        interests: Set<String>.from(MockRecommendationsData.defaultInterests),
        level: null,
        interactions: const <String, RecInteractionType>{},
      );
    }
  }

  Future<void> savePreferences({
    required Set<String> interests,
    required RecLevel? level,
    required Map<String, RecInteractionType> interactions,
  }) async {
    try {
      await _dataSource.savePreferences(
        interests: interests,
        level: level,
        interactions: interactions,
      );
    } catch (_) {}
  }
}
