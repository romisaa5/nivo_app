import 'package:nivo/features/focus_sessions/data/datasources/focus_sessions_firestore_data_source.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';

/// Repository persisting and retrieving chronological focus session history
/// from Cloud Firestore under `users/{uid}/sessions`.
class FocusSessionsRepo {
  const FocusSessionsRepo(this._dataSource);

  final FocusSessionsFirestoreDataSource _dataSource;

  Future<List<FocusSessionRecord>> fetchSessions() async {
    try {
      return await _dataSource.fetchSessions();
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveSession(FocusSessionRecord record) async {
    await _dataSource.saveSession(record);
  }
}
