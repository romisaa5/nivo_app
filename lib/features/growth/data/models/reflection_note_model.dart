/// Locally stored personal reflection note in Growth.
class ReflectionNoteModel {
  const ReflectionNoteModel({
    required this.id,
    required this.text,
    required this.createdAt,
  });

  final String id;
  final String text;
  final DateTime createdAt;
}
