import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

/// Locally stored or cloud-backed personal reflection note in Growth.
class ReflectionNoteModel {
  const ReflectionNoteModel({
    required this.id,
    required this.text,
    required this.createdAt,
  });

  final String id;
  final String text;
  final DateTime createdAt;

  Map<String, dynamic> toFirestoreJson() {
    return {
      'date': DateFormat('yyyy-MM-dd', 'en').format(createdAt),
      'text': text,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  static ReflectionNoteModel fromFirestoreDoc(
    String id,
    Map<String, dynamic> data,
  ) {
    final rawCreated = data['createdAt'];
    DateTime createdAt;
    if (rawCreated is Timestamp) {
      createdAt = rawCreated.toDate();
    } else {
      createdAt = DateTime.tryParse(data['date']?.toString() ?? '') ??
          DateTime.now();
    }
    return ReflectionNoteModel(
      id: id,
      text: data['text']?.toString() ?? '',
      createdAt: createdAt,
    );
  }
}
