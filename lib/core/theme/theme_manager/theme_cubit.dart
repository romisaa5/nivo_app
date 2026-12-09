import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/core/di/service_locator.dart';
import 'package:nivo/features/profile_settings/data/repos/profile_repo.dart';
import '../../helpers/shared_pref_helper.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  static const String _themeKey = 'app_theme_mode';

  ThemeCubit({ProfileRepo? profileRepo})
      : _profileRepo = profileRepo,
        super(ThemeMode.dark) {
    _loadSavedTheme();
  }

  final ProfileRepo? _profileRepo;

  ProfileRepo get _repo => _profileRepo ?? getIt<ProfileRepo>();

  // Load the saved theme from SharedPreferences, preserving Dark Mode as default.
  void _loadSavedTheme() {
    final savedThemeIndex = SharedPrefHelper.prefs.getInt(_themeKey);
    if (savedThemeIndex != null &&
        savedThemeIndex >= 0 &&
        savedThemeIndex < ThemeMode.values.length) {
      emit(ThemeMode.values[savedThemeIndex]);
    }
  }

  Future<void> applyThemeLocalOnly(ThemeMode newMode) async {
    await SharedPrefHelper.setData(key: _themeKey, value: newMode.index);
    if (!isClosed) emit(newMode);
  }

  // Update theme and save to SharedPreferences + Cloud Firestore backup.
  Future<void> updateTheme(ThemeMode newMode) async {
    await SharedPrefHelper.setData(key: _themeKey, value: newMode.index);
    emit(newMode);
    await _repo.updateThemeMode(newMode);
  }

  // Get current theme mode as string for display
  String get currentThemeName {
    switch (state) {
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.system:
        return 'System';
    }
  }
}
