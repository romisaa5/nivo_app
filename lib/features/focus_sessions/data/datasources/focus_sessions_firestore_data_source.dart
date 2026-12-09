import 'package:nivo/core/firebase/firestore_paths.dart';
import 'package:nivo/core/firebase/firestore_service.dart';
import 'package:nivo/features/focus_sessions/data/models/focus_session_record.dart';

/// Firestore data source handling `users/{uid}/sessions/{sessionId}`.
class FocusSessionsFirestoreDataSource {
  const FocusSessionsFirestoreDataSource(this._firestore);

  final FirestoreService _firestore;

  Future<List<FocusSessionRecord>> fetchSessions({int limit = 100}) async {
    final docs = await _firestore.getSubcollection(
      FirestorePaths.sessions,
      orderBy: 'createdAt',
      descending: true,
      limit: limit,
    );
    return docs
        .map((d) => FocusSessionRecord.fromFirestoreDoc(d.id, d.data()))
        .toList();
  }

  Future<void> saveSession(FocusSessionRecord record) async {
    await _firestore.setSubDoc(
      FirestorePaths.sessions,
      record.id,
      record.toFirestoreJson(),
    );
  }
}
