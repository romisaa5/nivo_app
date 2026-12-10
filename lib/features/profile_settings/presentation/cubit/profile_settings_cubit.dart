import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/core/di/service_locator.dart';
import 'package:nivo/core/helpers/shared_pref_helper.dart';
import 'package:nivo/core/theme/theme_manager/theme_cubit.dart';
import 'package:nivo/core/utils/shared_pref_keys.dart';
import 'package:nivo/features/profile_settings/data/repos/profile_repo.dart';
import 'package:nivo/features/profile_settings/presentation/cubit/profile_settings_state.dart';

/// Cubit managing app locale (`ar`/`en`), profile display info, and
/// app preference toggles backed by [SharedPrefHelper] + [ProfileRepo].
class ProfileSettingsCubit extends Cubit<ProfileSettingsState> {
  ProfileSettingsCubit({ProfileRepo? profileRepo})
      : _profileRepo = profileRepo,
        super(const ProfileSettingsState()) {
    _loadPreferences();
  }

  final ProfileRepo? _profileRepo;

  ProfileRepo get _repo => _profileRepo ?? getIt<ProfileRepo>();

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

  Future<void> syncFromCloud(ThemeCubit themeCubit) async {
    final cloud = await _repo.fetchCloudProfile();
    if (cloud == null || isClosed) return;

    var next = state;
    if (cloud.name != null && cloud.name!.trim().isNotEmpty) {
      final name = cloud.name!.trim();
      await SharedPrefHelper.setData(
        key: SharedPrefKeys.profileDisplayName,
        value: name,
      );
      next = next.copyWith(customDisplayName: name);
    }
    if (cloud.locale == 'en' || cloud.locale == 'ar') {
      await SharedPrefHelper.setData(
        key: SharedPrefKeys.appLocale,
        value: cloud.locale!,
      );
      next = next.copyWith(locale: Locale(cloud.locale!));
    }
    if (cloud.reduceAnimations != null) {
      await SharedPrefHelper.setData(
        key: SharedPrefKeys.reduceAnimations,
        value: cloud.reduceAnimations!,
      );
      next = next.copyWith(reduceAnimations: cloud.reduceAnimations!);
    }
    if (cloud.dailyReminderEnabled != null) {
      await SharedPrefHelper.setData(
        key: SharedPrefKeys.dailyReminderEnabled,
        value: cloud.dailyReminderEnabled!,
      );
      next = next.copyWith(dailyReminderEnabled: cloud.dailyReminderEnabled!);
    }
    if (!isClosed) emit(next);

    if (cloud.themeMode == 'light') {
      await themeCubit.applyThemeLocalOnly(ThemeMode.light);
    } else if (cloud.themeMode == 'dark') {
      await themeCubit.applyThemeLocalOnly(ThemeMode.dark);
    }
  }

  Future<void> setLocale(Locale locale) async {
    if (state.locale.languageCode == locale.languageCode) return;
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.appLocale,
      value: locale.languageCode,
    );
    emit(state.copyWith(locale: locale));
    await _repo.updateLocale(locale);
  }

  Future<void> updateDisplayName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.profileDisplayName,
      value: trimmed,
    );
    emit(state.copyWith(customDisplayName: trimmed));
    await _repo.updateDisplayName(trimmed);
  }

  Future<void> toggleReduceAnimations(bool value) async {
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.reduceAnimations,
      value: value,
    );
    emit(state.copyWith(reduceAnimations: value));
    await _repo.updateReduceAnimations(value);
  }

  Future<void> toggleDailyReminder(bool value) async {
    await SharedPrefHelper.setData(
      key: SharedPrefKeys.dailyReminderEnabled,
      value: value,
    );
    emit(state.copyWith(dailyReminderEnabled: value));
    await _repo.updateDailyReminder(value);
  }

  void clearUserScopedProfile() {
    emit(state.copyWith(customDisplayName: ''));
  }
}
