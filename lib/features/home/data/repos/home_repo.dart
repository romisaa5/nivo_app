import 'package:nivo/core/networking/api_error_handler.dart';
import 'package:nivo/core/networking/api_result.dart';
import 'package:nivo/features/home/data/datasources/home_firestore_data_source.dart';
import 'package:nivo/features/home/data/datasources/home_remote_data_source.dart';
import 'package:nivo/features/home/data/models/daily_check_in_model.dart';
import 'package:nivo/features/home/data/models/productivity_prediction_request.dart';
import 'package:nivo/features/home/data/models/productivity_prediction_response.dart';

/// Repository coordinating FastAPI productivity predictions with Cloud Firestore
/// persistence under `users/{uid}/daily_checkins/{yyyy-MM-dd}`.
class HomeRepo {
  const HomeRepo(
    this._remoteDataSource,
    this._firestoreDataSource,
  );

  final HomeRemoteDataSource _remoteDataSource;
  final HomeFirestoreDataSource _firestoreDataSource;

  Future<ApiResult<ProductivityHealthResponse>> checkApiHealth() async {
    try {
      final res = await _remoteDataSource.checkHealth();
      return ApiSuccess(res);
    } catch (e) {
      return ApiErrorHandler.handle<ProductivityHealthResponse>(e);
    }
  }

  Future<TodayCheckInSnapshot> loadTodaySnapshot() async {
    try {
      return await _firestoreDataSource.loadTodayCheckIn();
    } catch (_) {
      return const TodayCheckInSnapshot();
    }
  }

  Future<List<Map<String, dynamic>>> loadRecentCheckIns({
    int limit = 30,
  }) async {
    try {
      return await _firestoreDataSource.loadRecentCheckIns(limit: limit);
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveDailyMoodState({
    int? mood,
    int? energy,
    int? mentalLoad,
    int? focusLevel,
  }) async {
    try {
      await _firestoreDataSource.saveDailyMoodState(
        mood: mood,
        energy: energy,
        mentalLoad: mentalLoad,
        focusLevel: focusLevel,
      );
    } catch (_) {
      // Non-blocking cloud sync for quick mood chips.
    }
  }

  /// Calls `POST /predict`, computes the semantic productivity level, and
  /// saves the prediction into Cloud Firestore for persistence across restarts.
  Future<ApiResult<DailyCheckInModel>> submitDailyCheckIn({
    required double sleepHours,
    required double plannedStudyHours,
    required double phoneHoursYesterday,
    required int stressLevel,
    required int focusLevel,
  }) async {
    try {
      final request = ProductivityPredictionRequest(
        sleepHours: sleepHours,
        studyHoursPerDay: plannedStudyHours,
        stressLevel: stressLevel,
        phoneUsageHours: phoneHoursYesterday,
        focusLevel1To5: focusLevel,
      );

      final response = await _remoteDataSource.predictProductivity(request);
      final score = response.productivityScore;
      final model = DailyCheckInModel(
        sleepHours: sleepHours,
        plannedStudyHours: plannedStudyHours,
        phoneHoursYesterday: phoneHoursYesterday,
        stressLevel: stressLevel,
        focusLevel: focusLevel,
        score: score,
        level: DailyCheckInModel.levelForScore(score),
      );

      await _firestoreDataSource.saveDailyCheckInPrediction(model);
      return ApiSuccess(model);
    } catch (e) {
      return ApiErrorHandler.handle<DailyCheckInModel>(e);
    }
  }
}
