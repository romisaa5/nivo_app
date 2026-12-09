import 'package:nivo/core/firebase/firestore_paths.dart';
import 'package:nivo/core/firebase/firestore_service.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/features/library/data/models/library_resource_model.dart';

/// Firestore data source managing `users/{uid}/library/{itemId}`.
class LibraryFirestoreDataSource {
  const LibraryFirestoreDataSource(this._firestore);

  final FirestoreService _firestore;

  Future<List<LibraryResourceModel>> fetchAll() async {
    final docs = await _firestore.getSubcollection(
      FirestorePaths.library,
      orderBy: 'createdAt',
      descending: true,
    );
    return docs
        .map((d) => LibraryResourceModel.fromFirestoreDoc(d.id, d.data()))
        .toList();
  }

  Future<void> saveItem(LibraryResourceModel item) async {
    await _firestore.setSubDoc(
      FirestorePaths.library,
      item.id,
      item.toFirestoreJson(),
    );
  }

  Future<void> updateStatus(String itemId, ResourceStatus status) async {
    await _firestore.updateSubDoc(
      FirestorePaths.library,
      itemId,
      {'status': status.index},
    );
  }

  Future<void> deleteItem(String itemId) async {
    await _firestore.deleteSubDoc(FirestorePaths.library, itemId);
  }
}
