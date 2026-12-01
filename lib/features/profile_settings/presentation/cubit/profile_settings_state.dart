import 'package:flutter/material.dart';

/// Immutable state for global locale, profile display info, and UI
/// preference toggles.
class ProfileSettingsState {
  const ProfileSettingsState({
    this.locale = const Locale('ar'),
    this.customDisplayName = '',
    this.reduceAnimations = false,
    this.dailyReminderEnabled = true,
  });

  final Locale locale;
  final String customDisplayName;
  final bool reduceAnimations;
  final bool dailyReminderEnabled;

  ProfileSettingsState copyWith({
    Locale? locale,
    String? customDisplayName,
    bool? reduceAnimations,
    bool? dailyReminderEnabled,
  }) {
    return ProfileSettingsState(
      locale: locale ?? this.locale,
      customDisplayName: customDisplayName ?? this.customDisplayName,
      reduceAnimations: reduceAnimations ?? this.reduceAnimations,
      dailyReminderEnabled: dailyReminderEnabled ?? this.dailyReminderEnabled,
    );
  }
}
