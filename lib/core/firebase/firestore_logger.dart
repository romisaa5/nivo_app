import 'package:flutter/foundation.dart';

/// Lightweight debug terminal logger for Cloud Firestore operations so reads,
/// writes, deletes, streams, and failures appear clearly alongside [PrettyDioLogger].
class FirestoreLogger {
  const FirestoreLogger._();

  static void logRead(String path, {int? count}) {
    if (!kDebugMode) return;
    final suffix = count != null ? ' ($count docs)' : '';
    debugPrint('[FIRESTORE][READ] $path$suffix');
  }

  static void logWrite(String path, {Map<String, dynamic>? payload}) {
    if (!kDebugMode) return;
    final keys = payload != null ? ' keys=${payload.keys.toList()}' : '';
    debugPrint('[FIRESTORE][WRITE] $path$keys');
  }

  static void logDelete(String path) {
    if (!kDebugMode) return;
    debugPrint('[FIRESTORE][DELETE] $path');
  }

  static void logStream(String path, int count) {
    if (!kDebugMode) return;
    debugPrint('[FIRESTORE][STREAM] $path -> $count docs');
  }

  static void logError(String operation, String path, Object error) {
    if (!kDebugMode) return;
    debugPrint('[FIRESTORE][ERROR][$operation] $path -> $error');
  }
}
