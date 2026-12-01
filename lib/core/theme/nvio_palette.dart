import 'package:flutter/material.dart';
import 'package:nivo/core/theme/app_colors/custom_app_colors.dart';
import 'package:nivo/core/theme/theme_manager/theme_extensions.dart';

/// Shared theme-aware color palette for the NVIO shell, dashboard, and check-in
/// features, derived exclusively from [CustomAppColors] and [context.isDarkMode].
class NvioPalette {
  const NvioPalette._({
    required this.scaffoldBackground,
    required this.appBarBackground,
    required this.navBarBackground,
    required this.navBarActivePill,
    required this.cardBackground,
    required this.heroCardStart,
    required this.heroCardEnd,
    required this.cardBorder,
    required this.elevatedSurface,
    required this.elevatedBorder,
    required this.dividerColor,
    required this.titleColor,
    required this.bodyColor,
    required this.mutedColor,
    required this.accentPrimary,
    required this.accentLight,
    required this.accentBorder,
    required this.accentSoftFill,
    required this.onAccent,
    required this.speechBubbleBackground,
    required this.speechBubbleText,
    required this.speechBubbleBorder,
    required this.mascotGlow,
    required this.successColor,
    required this.successSoftFill,
    required this.warningColor,
    required this.warningSoftFill,
    required this.errorColor,
    required this.errorSoftFill,
    required this.infoColor,
    required this.infoSoftFill,
    required this.streakBackground,
    required this.streakBorder,
    required this.streakText,
    required this.sheetBackdrop,
    required this.sheetHandle,
  });

  final Color scaffoldBackground;
  final Color appBarBackground;
  final Color navBarBackground;
  final Color navBarActivePill;
  final Color cardBackground;
  final Color heroCardStart;
  final Color heroCardEnd;
  final Color cardBorder;
  final Color elevatedSurface;
  final Color elevatedBorder;
  final Color dividerColor;
  final Color titleColor;
  final Color bodyColor;
  final Color mutedColor;
  final Color accentPrimary;
  final Color accentLight;
  final Color accentBorder;
  final Color accentSoftFill;
  final Color onAccent;
  final Color speechBubbleBackground;
  final Color speechBubbleText;
  final Color speechBubbleBorder;
  final Color mascotGlow;
  final Color successColor;
  final Color successSoftFill;
  final Color warningColor;
  final Color warningSoftFill;
  final Color errorColor;
  final Color errorSoftFill;
  final Color infoColor;
  final Color infoSoftFill;
  final Color streakBackground;
  final Color streakBorder;
  final Color streakText;
  final Color sheetBackdrop;
  final Color sheetHandle;

  factory NvioPalette.of(BuildContext context) {
    final CustomAppColors colors = context.customAppColors;
    final bool isDark = context.isDarkMode;

    final accentPrimary = Color.lerp(colors.info300, colors.info900, 0.35)!;
    final accentLight = isDark
        ? Color.lerp(colors.info300, colors.grey0, 0.25)!
        : colors.info500;
    final successBase = colors.greenGradient.first;
    final warningBase = colors.warning500;
    final errorBase = colors.error500;
    final infoBase = colors.info700;

    return NvioPalette._(
      scaffoldBackground: isDark ? colors.primary900 : colors.background,
      appBarBackground: isDark
          ? colors.primary900.withValues(alpha: 0.86)
          : colors.grey0.withValues(alpha: 0.88),
      navBarBackground: isDark
          ? Color.lerp(colors.primary900, colors.info900, 0.16)!
          : colors.grey0,
      navBarActivePill: isDark
          ? accentPrimary.withValues(alpha: 0.30)
          : colors.info300.withValues(alpha: 0.14),
      cardBackground: isDark
          ? Color.lerp(colors.primary900, colors.info900, 0.20)!
          : colors.grey0,
      heroCardStart: isDark
          ? Color.lerp(colors.primary800, colors.info500, 0.26)!
          : Color.lerp(colors.grey0, colors.info300, 0.08)!,
      heroCardEnd: isDark
          ? Color.lerp(colors.primary900, colors.info900, 0.22)!
          : colors.grey0,
      cardBorder: isDark
          ? Color.lerp(colors.primary700, colors.info300, 0.26)!
              .withValues(alpha: 0.42)
          : colors.grey100,
      elevatedSurface: isDark
          ? Color.lerp(colors.primary800, colors.info900, 0.32)!
          : colors.grey50,
      elevatedBorder: isDark
          ? Color.lerp(colors.primary600, colors.info300, 0.22)!
              .withValues(alpha: 0.40)
          : colors.grey200,
      dividerColor: isDark
          ? colors.primary600.withValues(alpha: 0.28)
          : colors.grey100,
      titleColor: isDark ? colors.grey0 : colors.primary900,
      bodyColor: isDark
          ? colors.primary100.withValues(alpha: 0.88)
          : colors.neutral700,
      mutedColor: isDark
          ? colors.primary200.withValues(alpha: 0.68)
          : colors.neutral500,
      accentPrimary: accentPrimary,
      accentLight: accentLight,
      accentBorder: colors.info300.withValues(alpha: 0.55),
      accentSoftFill: colors.info300.withValues(alpha: isDark ? 0.16 : 0.10),
      onAccent: colors.grey0,
      speechBubbleBackground: isDark
          ? Color.lerp(colors.primary200, colors.grey0, 0.45)!
          : Color.lerp(colors.info300, colors.grey0, 0.88)!,
      speechBubbleText: colors.primary900,
      speechBubbleBorder: isDark
          ? colors.grey0.withValues(alpha: 0.16)
          : colors.info300.withValues(alpha: 0.28),
      mascotGlow: isDark
          ? colors.info700.withValues(alpha: 0.26)
          : colors.info300.withValues(alpha: 0.14),
      successColor: isDark
          ? Color.lerp(successBase, colors.grey0, 0.22)!
          : colors.greenGradient.last,
      successSoftFill: successBase.withValues(alpha: isDark ? 0.14 : 0.10),
      warningColor: warningBase,
      warningSoftFill: warningBase.withValues(alpha: isDark ? 0.16 : 0.12),
      errorColor: errorBase,
      errorSoftFill: errorBase.withValues(alpha: isDark ? 0.16 : 0.10),
      infoColor: isDark ? colors.primary300 : infoBase,
      infoSoftFill: infoBase.withValues(alpha: isDark ? 0.18 : 0.10),
      streakBackground: isDark
          ? Color.lerp(colors.primary800, colors.info900, 0.28)!
          : warningBase.withValues(alpha: 0.10),
      streakBorder: isDark
          ? colors.primary600.withValues(alpha: 0.45)
          : warningBase.withValues(alpha: 0.35),
      streakText: isDark ? colors.primary100 : colors.primary800,
      sheetBackdrop: colors.black.withValues(alpha: 0.55),
      sheetHandle: isDark ? colors.primary400 : colors.grey300,
    );
  }
}
