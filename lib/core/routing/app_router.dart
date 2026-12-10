import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nivo/core/helpers/shared_pref_helper.dart';
import 'package:nivo/core/routing/routes.dart';
import 'package:nivo/core/utils/shared_pref_keys.dart';
import 'package:nivo/features/authentication/presentation/screens/create_account_screen.dart';
import 'package:nivo/features/authentication/presentation/screens/login_screen.dart';
import 'package:nivo/features/main_shell/presentation/views/main_shell_view.dart';
import 'package:nivo/features/onboarding/data/models/onboarding_selections.dart';
import 'package:nivo/features/onboarding/presentation/views/onboarding_view.dart';

abstract class AppRouter {
  static late final GoRouter router;

  static void initRouter() {
    final onboardingCompleted =
        SharedPrefHelper.getBool(key: SharedPrefKeys.onboardingCompleted) ??
            false;
    final hasActiveSession =
        Firebase.apps.isNotEmpty && FirebaseAuth.instance.currentUser != null;

    final String initialLocation;
    if (hasActiveSession) {
      initialLocation = Routes.mainShell;
    } else if (onboardingCompleted) {
      initialLocation = Routes.login;
    } else {
      initialLocation = Routes.onboarding;
    }

    router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: Routes.onboarding,
          builder: (context, state) => const OnboardingView(),
        ),
        GoRoute(
          path: Routes.login,
          pageBuilder: (context, state) => _buildTransitionPage(
            state: state,
            child: const LoginScreen(),
          ),
        ),
        GoRoute(
          path: Routes.createAccount,
          pageBuilder: (context, state) => _buildTransitionPage(
            state: state,
            child: CreateAccountScreen(
              initialSelections: state.extra is OnboardingSelections
                  ? state.extra as OnboardingSelections
                  : null,
            ),
          ),
        ),
        GoRoute(
          path: Routes.mainShell,
          pageBuilder: (context, state) => _buildTransitionPage(
            state: state,
            child: const MainShellView(),
          ),
        ),
      ],
    );
  }

  static CustomTransitionPage<void> _buildTransitionPage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 360),
      reverseTransitionDuration: const Duration(milliseconds: 300),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.03),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}
