import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/di/service_locator.dart';
import 'package:nivo/core/routing/app_router.dart';
import 'package:nivo/features/authentication/manager/cubit/auth_cubit.dart';
import 'package:nivo/features/profile_settings/presentation/cubit/profile_settings_cubit.dart';
import 'package:nivo/features/profile_settings/presentation/cubit/profile_settings_state.dart';

import 'core/theme/theme_data/dark_them_data.dart';
import 'core/theme/theme_data/light_theme_data.dart';
import 'core/theme/theme_manager/theme_cubit.dart';
import 'generated/l10n.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => ThemeCubit()),
            BlocProvider(create: (_) => ProfileSettingsCubit()),
            BlocProvider(
              create: (_) => getIt<AuthCubit>()..restoreSession(),
            ),
          ],
          child: BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, newMode) {
              return BlocBuilder<ProfileSettingsCubit, ProfileSettingsState>(
                builder: (context, settingsState) {
                  return MaterialApp.router(
                    debugShowCheckedModeBanner: false,

                    // Set the app theme with smooth AnimatedTheme transitions
                    theme: getLightTheme(context),
                    darkTheme: getDarkTheme(context),
                    themeMode: newMode,
                    themeAnimationDuration: settingsState.reduceAnimations
                        ? Duration.zero
                        : const Duration(milliseconds: 280),
                    themeAnimationCurve: Curves.easeOutCubic,

                    // Add the localization delegates
                    localizationsDelegates: const [
                      S.delegate,
                      GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    locale: settingsState.locale,
                    supportedLocales: S.delegate.supportedLocales,

                    builder: (ctx, appChild) {
                      final media = MediaQuery.of(ctx);
                      return MediaQuery(
                        data: media.copyWith(
                          disableAnimations: settingsState.reduceAnimations ||
                              media.disableAnimations,
                        ),
                        child: appChild ?? const SizedBox.shrink(),
                      );
                    },

                    // Set the initial route based on user authentication and role
                    routerConfig: AppRouter.router,
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
