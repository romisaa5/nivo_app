import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nivo/features/focus_sessions/presentation/cubit/focus_session_cubit.dart';

/// Builds a smooth fade + directional slide [PageRouteBuilder] preserving the
/// active [FocusSessionCubit] across the 5 focus session screens.
PageRouteBuilder<T> buildFocusRoute<T>({
  required BuildContext context,
  required Widget page,
  FocusSessionCubit? cubit,
}) {
  final resolvedCubit = cubit ?? context.read<FocusSessionCubit>();
  final disableAnimations = MediaQuery.disableAnimationsOf(context);
  final isRtl = Directionality.of(context) == TextDirection.rtl;

  return PageRouteBuilder<T>(
    transitionDuration:
        disableAnimations ? Duration.zero : const Duration(milliseconds: 340),
    reverseTransitionDuration:
        disableAnimations ? Duration.zero : const Duration(milliseconds: 280),
    pageBuilder: (_, _, _) => BlocProvider.value(
      value: resolvedCubit,
      child: page,
    ),
    transitionsBuilder: (_, animation, _, child) {
      final curved =
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: Offset(isRtl ? -0.06 : 0.06, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}
