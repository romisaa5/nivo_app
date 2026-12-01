import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/core/helpers/shared_pref_helper.dart';
import 'package:nivo/core/utils/shared_pref_keys.dart';
import 'package:nivo/features/profile_settings/presentation/cubit/profile_settings_state.dart';

/// Cubit managing app locale (`ar`/`en`), editable mock profile name, and
/// app preference toggles persisted in [SharedPrefHelper].
class ProfileSettingsCubit extends Cubit<ProfileSettingsState> {
  ProfileSettingsCubit() : super(const ProfileSettingsState()) {
    _loadPreferences();
  }

  void _loadPreferences() {
    final savedLang = SharedPrefHelper.getString(key: SharedPrefKeys.appLocale);
    final savedName =
        SharedPrefHelper.getString(key: SharedPrefKeys.profileDisplayName);
    final savedReduce =
        SharedPrefHelper.getBool(key: SharedPrefKeys.reduceAnimations);
    final savedReminder = SharedPrefHelper.prefs
        .getBool(SharedPrefKeys.dailyReminderEnabled);

    emit(
      ProfileSettingsState(
        locale: Locale(
          (savedLang == 'en' || savedLang == 'ar') ? savedLang! : 'ar',
        ),
        customDisplayName: savedName ?? '',
        reduceAnimations: savedReduce ?? false,
        dailyReminderEnabled: savedReminder ?? true,
      ),
    );
  }

  Future<void> setLocale(Locale locale) async {
    if (state.locale.languageCode == locale.languageCode) return;
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.appLocale,
      value: locale.languageCode,
    );
    emit(state.copyWith(locale: locale));
  }

  Future<void> updateDisplayName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.profileDisplayName,
      value: trimmed,
    );
    emit(state.copyWith(customDisplayName: trimmed));
  }

  Future<void> toggleReduceAnimations(bool value) async {
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.reduceAnimations,
      value: value,
    );
    emit(state.copyWith(reduceAnimations: value));
  }

  Future<void> toggleDailyReminder(bool value) async {
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.dailyReminderEnabled,
      value: value,
    );
    emit(state.copyWith(dailyReminderEnabled: value));
  }
}
