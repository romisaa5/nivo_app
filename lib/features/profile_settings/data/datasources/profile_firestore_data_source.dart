import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nivo/core/firebase/firestore_service.dart';

/// Cloud snapshot of user profile fields stored under `users/{uid}`.
class CloudUserProfile {
  const CloudUserProfile({
    this.name,
    this.email,
    this.themeMode,
    this.locale,
    this.reduceAnimations,
    this.dailyReminderEnabled,
  });

  final String? name;
  final String? email;
  final String? themeMode;
  final String? locale;
  final bool? reduceAnimations;
  final bool? dailyReminderEnabled;

  factory CloudUserProfile.fromJson(Map<String, dynamic> json) {
    return CloudUserProfile(
      name: json['name']?.toString(),
      email: json['email']?.toString(),
      themeMode: json['themeMode']?.toString(),
      locale: json['locale']?.toString(),
      reduceAnimations: json['reduceAnimations'] as bool?,
      dailyReminderEnabled: json['dailyReminderEnabled'] as bool?,
    );
  }
}

/// Firestore data source handling user profile and preference fields on
/// `users/{uid}`.
class ProfileFirestoreDataSource {
  const ProfileFirestoreDataSource(this._firestore);

  final FirestoreService _firestore;

  Future<CloudUserProfile?> fetchProfile() async {
    final data = await _firestore.getUserDoc();
    if (data == null) return null;
    return CloudUserProfile.fromJson(data);
  }

  Future<void> patchProfile(Map<String, dynamic> patch) async {
    if (_firestore.currentUid == null) return;
    await _firestore.setUserDoc({
      ...patch,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}
