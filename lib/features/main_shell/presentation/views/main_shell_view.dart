import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nivo/core/helpers/app_snackbar.dart';
import 'package:nivo/core/routing/routes.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/theme/theme_manager/theme_extensions.dart';
import 'package:nivo/features/authentication/manager/cubit/auth_cubit.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_cubit.dart';
import 'package:nivo/features/home/presentation/cubit/home_ui_cubit.dart';
import 'package:nivo/features/home/presentation/views/home_view.dart';
import 'package:nivo/features/main_shell/presentation/cubit/main_shell_cubit.dart';
import 'package:nivo/features/main_shell/presentation/widgets/custom_confirm_sheet.dart';
import 'package:nivo/features/main_shell/presentation/widgets/nvio_app_bar.dart';
import 'package:nivo/features/main_shell/presentation/widgets/nvio_bottom_nav_bar.dart';
import 'package:nivo/features/main_shell/presentation/widgets/shell_tab_placeholder.dart';
import 'package:nivo/features/nevo_chat/presentation/cubit/nevo_chat_cubit.dart';
import 'package:nivo/features/nevo_chat/presentation/views/nevo_chat_view.dart';
import 'package:nivo/features/profile_settings/presentation/views/profile_settings_view.dart';
import 'package:nivo/generated/l10n.dart';

/// Top-level 5-tab application shell hosting the Home dashboard and peer tabs.
class MainShellView extends StatelessWidget {
  const MainShellView({super.key});

  Future<void> _handleResetDemo(BuildContext context) async {
    final s = S.of(context);
    final confirmed = await CustomConfirmSheet.show(
      context,
      title: s.shellResetDemoTitle,
      description: s.shellResetDemoDescription,
      confirmLabel: s.shellResetDemoConfirm,
      cancelLabel: s.shellCancel,
    );
    if (!confirmed || !context.mounted) return;
    context.read<HomeUiCubit>().resetDemo();
    context.read<NevoChatCubit>().resetChat();
    AppSnackBar.showSuccess(context, s.shellDemoResetDone);
  }

  Future<void> _handleLogout(BuildContext context) async {
    final s = S.of(context);
    final confirmed = await CustomConfirmSheet.show(
      context,
      title: s.shellLogoutTitle,
      description: s.shellLogoutDescription,
      confirmLabel: s.shellLogoutConfirm,
      cancelLabel: s.shellCancel,
      isDestructive: true,
    );
    if (!confirmed || !context.mounted) return;
    await context.read<AuthCubit>().signOut();
    if (!context.mounted) return;
    context.go(Routes.login);
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MainShellCubit()),
        BlocProvider(create: (_) => HomeUiCubit()),
        BlocProvider(create: (_) => NevoChatCubit()),
        BlocProvider(
          create: (_) => FocusSessionCubit(isArabic: isArabic),
        ),
      ],
      child: Builder(
        builder: (context) {
          final palette = NvioPalette.of(context);
          final s = S.of(context);
          final disableAnimations = MediaQuery.disableAnimationsOf(context);
          final isRtl = Directionality.of(context) == TextDirection.rtl;
          final overlayStyle = context.isDarkMode
              ? SystemUiOverlayStyle.light
              : SystemUiOverlayStyle.dark;

          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: overlayStyle,
            child: BlocBuilder<MainShellCubit, int>(
              builder: (context, currentIndex) {
                final tabBody = switch (currentIndex) {
                  0 => HomeView(
                      key: const ValueKey('tab_home'),
                      onOpenTab: (idx) =>
                          context.read<MainShellCubit>().selectTab(idx),
                    ),
                  1 => NevoChatView(
                      key: const ValueKey('tab_nevo'),
                      onOpenTab: (idx) =>
                          context.read<MainShellCubit>().selectTab(idx),
                    ),
                  2 => ShellTabPlaceholder(
                      key: const ValueKey('tab_growth'),
                      tabLabel: s.shellTabGrowth,
                    ),
                  3 => ShellTabPlaceholder(
                      key: const ValueKey('tab_planner'),
                      tabLabel: s.shellTabPlanner,
                    ),
                  4 => ShellTabPlaceholder(
                      key: const ValueKey('tab_library'),
                      tabLabel: s.shellTabLibrary,
                    ),
                  _ => ProfileSettingsView(
                      key: const ValueKey('tab_profile'),
                      onOpenTab: (idx) =>
                          context.read<MainShellCubit>().selectTab(idx),
                      onResetDemoTap: () => _handleResetDemo(context),
                      onLogoutTap: () => _handleLogout(context),
                    ),
                };

                return Scaffold(
                  backgroundColor: palette.scaffoldBackground,
                  extendBodyBehindAppBar: false,
                  appBar: NvioAppBar(
                    onResetDemoTap: () => _handleResetDemo(context),
                    onLogoutTap: () => _handleLogout(context),
                  ),
                  body: AnimatedSwitcher(
                    duration: disableAnimations
                        ? Duration.zero
                        : const Duration(milliseconds: 260),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, animation) {
                      final dx = isRtl ? -0.04 : 0.04;
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: Offset(dx, 0),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: tabBody,
                  ),
                  bottomNavigationBar: NvioBottomNavBar(
                    currentIndex: currentIndex,
                    onTap: (index) =>
                        context.read<MainShellCubit>().selectTab(index),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
