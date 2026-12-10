import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:nivo/core/firebase/firestore_logger.dart';
import 'package:nivo/core/firebase/firestore_paths.dart';

/// User-scoped Cloud Firestore helper always anchored to
/// `FirebaseAuth.instance.currentUser?.uid`.
class FirestoreService {
  FirestoreService({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : _firestoreOverride = firestore,
        _authOverride = auth;

  final FirebaseFirestore? _firestoreOverride;
  final FirebaseAuth? _authOverride;

  bool get isReady => Firebase.apps.isNotEmpty;

  FirebaseFirestore get _db => _firestoreOverride ?? FirebaseFirestore.instance;
  FirebaseAuth get _auth => _authOverride ?? FirebaseAuth.instance;

  String? get currentUid => isReady ? _auth.currentUser?.uid : null;

  DocumentReference<Map<String, dynamic>>? userDoc([String? uidOverride]) {
    if (!isReady) return null;
    final uid = uidOverride ?? currentUid;
    if (uid == null || uid.isEmpty) return null;
    return _db.collection(FirestorePaths.users).doc(uid);
  }

  CollectionReference<Map<String, dynamic>>? userSubcollection(
    String subcollection, [
    String? uidOverride,
  ]) {
    return userDoc(uidOverride)?.collection(subcollection);
  }

  Future<Map<String, dynamic>?> getUserDoc([String? uidOverride]) async {
    final doc = userDoc(uidOverride);
    if (doc == null) return null;
    try {
      final snap = await doc.get();
      FirestoreLogger.logRead(doc.path, count: snap.exists ? 1 : 0);
      return snap.data();
    } catch (e) {
      FirestoreLogger.logError('GET_DOC', doc.path, e);
      rethrow;
    }
  }

  Future<void> setUserDoc(
    Map<String, dynamic> data, {
    bool merge = true,
    String? uidOverride,
  }) async {
    final doc = userDoc(uidOverride);
    if (doc == null) return;
    try {
      await doc.set(data, SetOptions(merge: merge));
      FirestoreLogger.logWrite(doc.path, payload: data);
    } catch (e) {
      FirestoreLogger.logError('SET_DOC', doc.path, e);
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getSubDoc(
    String subcollection,
    String docId, [
    String? uidOverride,
  ]) async {
    final col = userSubcollection(subcollection, uidOverride);
    if (col == null) return null;
    final ref = col.doc(docId);
    try {
      final snap = await ref.get();
      FirestoreLogger.logRead(ref.path, count: snap.exists ? 1 : 0);
      return snap.data();
    } catch (e) {
      FirestoreLogger.logError('GET_SUB_DOC', ref.path, e);
      rethrow;
    }
  }

  Future<void> setSubDoc(
    String subcollection,
    String docId,
    Map<String, dynamic> data, {
    bool merge = true,
    String? uidOverride,
  }) async {
    final col = userSubcollection(subcollection, uidOverride);
    if (col == null) return;
    final ref = col.doc(docId);
    try {
      await ref.set(data, SetOptions(merge: merge));
      FirestoreLogger.logWrite(ref.path, payload: data);
    } catch (e) {
      FirestoreLogger.logError('SET_SUB_DOC', ref.path, e);
      rethrow;
    }
  }

  Future<void> updateSubDoc(
    String subcollection,
    String docId,
    Map<String, dynamic> data, [
    String? uidOverride,
  ]) async {
    final col = userSubcollection(subcollection, uidOverride);
    if (col == null) return;
    final ref = col.doc(docId);
    try {
      await ref.update(data);
      FirestoreLogger.logWrite(ref.path, payload: data);
    } catch (e) {
      FirestoreLogger.logError('UPDATE_SUB_DOC', ref.path, e);
      rethrow;
    }
  }

  Future<void> deleteSubDoc(
    String subcollection,
    String docId, [
    String? uidOverride,
  ]) async {
    final col = userSubcollection(subcollection, uidOverride);
    if (col == null) return;
    final ref = col.doc(docId);
    try {
      await ref.delete();
      FirestoreLogger.logDelete(ref.path);
    } catch (e) {
      FirestoreLogger.logError('DELETE_SUB_DOC', ref.path, e);
      rethrow;
    }
  }

  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> getSubcollection(
    String subcollection, {
    String? orderBy,
    bool descending = false,
    int? limit,
    String? uidOverride,
  }) async {
    final col = userSubcollection(subcollection, uidOverride);
    if (col == null) return const [];
    try {
      Query<Map<String, dynamic>> query = col;
      if (orderBy != null) {
        query = query.orderBy(orderBy, descending: descending);
      }
      if (limit != null) {
        query = query.limit(limit);
      }
      final snap = await query.get();
      FirestoreLogger.logRead(col.path, count: snap.docs.length);
      return snap.docs;
    } catch (e) {
      FirestoreLogger.logError('GET_COL', col.path, e);
      rethrow;
    }
  }

  Stream<List<QueryDocumentSnapshot<Map<String, dynamic>>>> watchSubcollection(
    String subcollection, {
    String? orderBy,
    bool descending = false,
    String? uidOverride,
  }) {
    final col = userSubcollection(subcollection, uidOverride);
    if (col == null) {
      return const Stream<List<QueryDocumentSnapshot<Map<String, dynamic>>>>.empty();
    }
    Query<Map<String, dynamic>> query = col;
    if (orderBy != null) {
      query = query.orderBy(orderBy, descending: descending);
    }
    return query.snapshots().map((snap) {
      FirestoreLogger.logStream(col.path, snap.docs.length);
      return snap.docs;
    });
  }
}
