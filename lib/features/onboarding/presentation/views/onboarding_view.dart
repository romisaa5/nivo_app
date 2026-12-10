import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/helpers/shared_pref_helper.dart';
import 'package:nivo/core/routing/routes.dart';
import 'package:nivo/core/theme/theme_manager/theme_extensions.dart';
import 'package:nivo/core/utils/shared_pref_keys.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:nivo/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:nivo/features/onboarding/presentation/widgets/onboarding_areas_step.dart';
import 'package:nivo/features/onboarding/presentation/widgets/onboarding_background.dart';
import 'package:nivo/features/onboarding/presentation/widgets/onboarding_dots_indicator.dart';
import 'package:nivo/features/onboarding/presentation/widgets/onboarding_story_step.dart';
import 'package:nivo/features/onboarding/presentation/widgets/onboarding_welcome_step.dart';

/// Calm 3-step Onboarding flow wrapped in a centered [NvioCard] with morphing
/// indicator dots and Firestore preference forwarding on signup.
class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  Future<void> _completeAndGo(BuildContext context, String route, [Object? extra]) async {
    await SharedPrefHelper.setData(key: SharedPrefKeys.onboardingCompleted, value: true);
    if (context.mounted) context.go(route, extra: extra);
  }

  Widget _buildStep(BuildContext context, OnboardingCubit cubit, OnboardingState state) {
    return switch (state.currentStep) {
      0 => OnboardingWelcomeStep(
          key: const ValueKey<int>(0),
          onStart: cubit.nextStep,
          onHaveAccount: () => _completeAndGo(context, Routes.login),
        ),
      1 => OnboardingStoryStep(key: const ValueKey<int>(1), onContinue: cubit.nextStep),
      _ => OnboardingAreasStep(
          key: const ValueKey<int>(2),
          state: state,
          onToggleArea: cubit.toggleArea,
          onTogglePriority: cubit.togglePriority,
          onFinish: () => _completeAndGo(context, Routes.createAccount, cubit.resolveSelectionsForRegistration()),
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnim = MediaQuery.disableAnimationsOf(context);
    final overlay = context.isDarkMode ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark;

    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          final cubit = context.read<OnboardingCubit>();
          return PopScope(
            canPop: state.currentStep == 0,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop && state.currentStep > 0) cubit.previousStep();
            },
            child: AnnotatedRegion<SystemUiOverlayStyle>(
              value: overlay,
              child: Scaffold(
                body: OnboardingBackground(
                  child: SafeArea(
                    child: LayoutBuilder(
                      builder: (context, box) => SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w, vertical: 20.h),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: (box.maxHeight - 40.h).clamp(0.0, double.infinity)),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 540),
                              child: NvioCard(
                                style: NvioCardStyle.heroGradient,
                                padding: EdgeInsetsDirectional.fromSTEB(20.w, 24.h, 20.w, 18.h),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    AnimatedSwitcher(
                                      duration: disableAnim ? Duration.zero : const Duration(milliseconds: 300),
                                      switchInCurve: Curves.easeOutCubic,
                                      switchOutCurve: Curves.easeInCubic,
                                      transitionBuilder: (child, anim) => FadeTransition(
                                        opacity: anim,
                                        child: SlideTransition(
                                          position: Tween<Offset>(
                                            begin: Offset(isRtl ? -0.05 : 0.05, 0),
                                            end: Offset.zero,
                                          ).animate(anim),
                                          child: child,
                                        ),
                                      ),
                                      child: _buildStep(context, cubit, state),
                                    ),
                                    20.h.ph,
                                    OnboardingDotsIndicator(
                                      totalSteps: OnboardingCubit.totalSteps,
                                      currentStep: state.currentStep,
                                      onDotTap: cubit.goToStep,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
