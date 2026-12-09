import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/theme/theme_manager/theme_cubit.dart';
import 'package:nivo/core/theme/theme_manager/theme_extensions.dart';
import 'package:nivo/core/widgets/staggered_spring_entrance.dart';
import 'package:nivo/features/authentication/manager/cubit/auth_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_cubit.dart';
import 'package:nivo/features/growth/presentation/cubit/growth_cubit.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_cubit.dart';
import 'package:nivo/features/main_shell/presentation/cubit/main_shell_cubit.dart';
import 'package:nivo/features/profile_settings/presentation/cubit/profile_settings_cubit.dart';
import 'package:nivo/features/profile_settings/presentation/cubit/profile_settings_state.dart';
import 'package:nivo/features/profile_settings/presentation/widgets/account_actions_card.dart';
import 'package:nivo/features/profile_settings/presentation/widgets/app_preferences_card.dart';
import 'package:nivo/features/profile_settings/presentation/widgets/appearance_theme_card.dart';
import 'package:nivo/features/profile_settings/presentation/widgets/edit_profile_sheet.dart';
import 'package:nivo/features/profile_settings/presentation/widgets/language_selector_card.dart';
import 'package:nivo/features/profile_settings/presentation/widgets/profile_header_card.dart';
import 'package:nivo/generated/l10n.dart';

/// Profile & Settings tab composing theme, language, preferences, and account
/// management cards.
class ProfileSettingsView extends StatelessWidget {
  const ProfileSettingsView({
    super.key,
    required this.onOpenTab,
    required this.onResetDemoTap,
    required this.onLogoutTap,
  });

  final ValueChanged<int> onOpenTab;
  final VoidCallback onResetDemoTap;
  final VoidCallback onLogoutTap;

  Future<void> _editName(BuildContext context, String currentName) async {
    final s = S.of(context);
    final updated = await EditProfileSheet.show(context, initialName: currentName);
    if (updated == null || !context.mounted) return;
    await context.read<ProfileSettingsCubit>().updateDisplayName(updated);
    if (!context.mounted) return;
    AppSnackBar.showSuccess(context, s.profileEditUpdatedSnackbar);
  }

  Future<void> _switchLocale(BuildContext context, Locale locale) async {
    await context.read<ProfileSettingsCubit>().setLocale(locale);
    final loadedS = await S.load(locale);
    if (!context.mounted) return;
    AppSnackBar.showSuccess(context, loadedS.profileLangUpdatedSnackbar);
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final authUser = context.read<AuthCubit>().currentUser;
    final streakDays = context.watch<HomeUiCubit>().state.streakDays;
    final totalSessions = context.watch<FocusSessionCubit>().state.history.length;
    final activePrioritiesCount =
        context.watch<GrowthCubit>().state.priorityAreas.length;

    return BlocBuilder<ProfileSettingsCubit, ProfileSettingsState>(
      builder: (context, settings) {
        final cubit = context.read<ProfileSettingsCubit>();
        final authName = authUser?.displayName?.trim() ?? '';
        final displayName = settings.customDisplayName.isNotEmpty
            ? settings.customDisplayName
            : (authName.isNotEmpty ? authName : s.homeDefaultUserName);
        final email = (authUser?.email.isNotEmpty ?? false)
            ? authUser!.email
            : s.profileDefaultEmail;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 28.h),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    s.profileTitle,
                    style: AppTextStyles.font24Bold.copyWith(
                      color: palette.titleColor,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  ),
                  14.h.ph,
                  StaggeredSpringEntrance(
                    index: 0,
                    child: ProfileHeaderCard(
                      displayName: displayName,
                      email: email,
                      totalSessions: totalSessions,
                      streakDays: streakDays,
                      activePriorities: activePrioritiesCount,
                      onEditTap: () => _editName(context, displayName),
                    ),
                  ),
                  14.h.ph,
                  StaggeredSpringEntrance(
                    index: 1,
                    child: AppearanceThemeCard(
                      isDarkMode: context.isDarkMode,
                      onThemeSelected: context.read<ThemeCubit>().updateTheme,
                    ),
                  ),
                  14.h.ph,
                  StaggeredSpringEntrance(
                    index: 2,
                    child: LanguageSelectorCard(
                      currentLocale: settings.locale,
                      onLocaleSelected: (l) => _switchLocale(context, l),
                    ),
                  ),
                  14.h.ph,
                  StaggeredSpringEntrance(
                    index: 3,
                    child: AppPreferencesCard(
                      reduceAnimations: settings.reduceAnimations,
                      dailyReminderEnabled: settings.dailyReminderEnabled,
                      onReduceAnimationsChanged: cubit.toggleReduceAnimations,
                      onDailyReminderChanged: cubit.toggleDailyReminder,
                      onOpenPriorities: () => onOpenTab(MainShellCubit.growthIndex),
                    ),
                  ),
                  14.h.ph,
                  StaggeredSpringEntrance(
                    index: 4,
                    child: AccountActionsCard(
                      onResetDemoTap: onResetDemoTap,
                      onLogoutTap: onLogoutTap,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
