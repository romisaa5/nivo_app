import 'package:nivo/core/firebase/firestore_paths.dart';
import 'package:nivo/core/firebase/firestore_service.dart';
import 'package:nivo/features/planner/data/models/planner_deadline_model.dart';
import 'package:nivo/features/planner/data/models/planner_item_model.dart';

/// Firestore data source managing `users/{uid}/plan_tasks`, `deadlines`,
/// and `availableHours` on `users/{uid}`.
class PlannerFirestoreDataSource {
  const PlannerFirestoreDataSource(this._firestore);

  final FirestoreService _firestore;

  Future<int> fetchAvailableHours() async {
    final doc = await _firestore.getUserDoc();
    final raw = (doc?['availableHours'] as num?)?.toInt() ?? 2;
    return raw.clamp(1, 4);
  }

  Future<void> saveAvailableHours(int hours) async {
    await _firestore.setUserDoc({'availableHours': hours.clamp(1, 4)});
  }

  Future<List<PlannerItemModel>> fetchTasks() async {
    final docs = await _firestore.getSubcollection(
      FirestorePaths.planTasks,
      orderBy: 'createdAt',
      descending: true,
    );
    return docs
        .map((d) => PlannerItemModel.fromFirestoreDoc(d.id, d.data()))
        .toList();
  }

  Future<void> saveTask(PlannerItemModel item) async {
    await _firestore.setSubDoc(
      FirestorePaths.planTasks,
      item.id,
      item.toFirestoreJson(),
    );
  }

  Future<void> updateTask(String id, Map<String, dynamic> patch) async {
    await _firestore.updateSubDoc(FirestorePaths.planTasks, id, patch);
  }

  Future<void> deleteTask(String id) async {
    await _firestore.deleteSubDoc(FirestorePaths.planTasks, id);
  }

  Future<List<PlannerDeadlineModel>> fetchDeadlines() async {
    final docs = await _firestore.getSubcollection(
      FirestorePaths.deadlines,
      orderBy: 'date',
    );
    return docs
        .map((d) => PlannerDeadlineModel.fromFirestoreDoc(d.id, d.data()))
        .toList();
  }

  Future<void> saveDeadline(PlannerDeadlineModel item) async {
    await _firestore.setSubDoc(
      FirestorePaths.deadlines,
      item.id,
      item.toFirestoreJson(),
    );
  }

  Future<void> deleteDeadline(String id) async {
    await _firestore.deleteSubDoc(FirestorePaths.deadlines, id);
  }
}
