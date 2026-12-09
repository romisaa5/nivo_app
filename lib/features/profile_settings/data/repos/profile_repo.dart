import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:nivo/features/profile_settings/data/datasources/profile_firestore_data_source.dart';

/// Repository synchronizing profile edits & preferences with `users/{uid}` in
/// Cloud Firestore alongside Firebase Auth display name updates.
class ProfileRepo {
  const ProfileRepo(this._dataSource);

  final ProfileFirestoreDataSource _dataSource;

  Future<CloudUserProfile?> fetchCloudProfile() async {
    try {
      return await _dataSource.fetchProfile();
    } catch (_) {
      return null;
    }
  }

  Future<void> updateDisplayName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await user.updateDisplayName(trimmed);
      }
      await _dataSource.patchProfile({'name': trimmed});
    } catch (_) {
      // Keep local update responsive when offline.
    }
  }

  Future<void> updateThemeMode(ThemeMode mode) async {
    final value = mode == ThemeMode.light ? 'light' : 'dark';
    try {
      await _dataSource.patchProfile({'themeMode': value});
    } catch (_) {}
  }

  Future<void> updateLocale(Locale locale) async {
    try {
      await _dataSource.patchProfile({'locale': locale.languageCode});
    } catch (_) {}
  }

  Future<void> updateReduceAnimations(bool enabled) async {
    try {
      await _dataSource.patchProfile({'reduceAnimations': enabled});
    } catch (_) {}
  }

  Future<void> updateDailyReminder(bool enabled) async {
    try {
      await _dataSource.patchProfile({'dailyReminderEnabled': enabled});
    } catch (_) {}
  }
}
