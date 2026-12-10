import 'package:nivo/features/library/data/datasources/library_firestore_data_source.dart';
import 'package:nivo/features/library/data/models/library_enums.dart';
import 'package:nivo/features/library/data/models/library_resource_model.dart';

/// Repository backing Personal Library ("مكتبتي") items with Cloud Firestore.
class LibraryRepo {
  const LibraryRepo(this._dataSource);

  final LibraryFirestoreDataSource _dataSource;

  Future<List<LibraryResourceModel>> fetchAll() async {
    try {
      return await _dataSource.fetchAll();
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveItem(LibraryResourceModel item) async {
    try {
      await _dataSource.saveItem(item);
    } catch (_) {}
  }

  Future<void> updateStatus(String itemId, ResourceStatus status) async {
    try {
      await _dataSource.updateStatus(itemId, status);
    } catch (_) {}
  }

  Future<void> deleteItem(String itemId) async {
    try {
      await _dataSource.deleteItem(itemId);
    } catch (_) {}
  }

  Future<void> deleteItems(Iterable<String> itemIds) async {
    for (final id in itemIds) {
      await deleteItem(id);
    }
  }
}
