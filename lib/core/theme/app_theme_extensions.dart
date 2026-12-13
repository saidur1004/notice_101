import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Spacing, radius, and sizing tokens attached to [ThemeData] so widgets never
/// hard-code magic layout numbers.
@immutable
class AppSpacingTheme extends ThemeExtension<AppSpacingTheme> {
  const AppSpacingTheme({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.xxl,
    required this.xxxl,
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusPill,
    required this.cardElevationUnread,
    required this.cardElevationRead,
    required this.iconBoxSize,
    required this.badgeDotSize,
    required this.minTapTarget,
  });

  static const AppSpacingTheme standard = AppSpacingTheme(
    xs: 4.0,
    sm: 8.0,
    md: 12.0,
    lg: 16.0,
    xl: 20.0,
    xxl: 24.0,
    xxxl: 32.0,
    radiusSm: 8.0,
    radiusMd: 12.0,
    radiusLg: 16.0,
    radiusPill: 999.0,
    cardElevationUnread: 1.0,
    cardElevationRead: 0.0,
    iconBoxSize: 40.0,
    badgeDotSize: 8.0,
    minTapTarget: 48.0,
  );

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double xxxl;
  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double radiusPill;
  final double cardElevationUnread;
  final double cardElevationRead;
  final double iconBoxSize;
  final double badgeDotSize;
  final double minTapTarget;

  @override
  AppSpacingTheme copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? xxxl,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusPill,
    double? cardElevationUnread,
    double? cardElevationRead,
    double? iconBoxSize,
    double? badgeDotSize,
    double? minTapTarget,
  }) {
    return AppSpacingTheme(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      xxxl: xxxl ?? this.xxxl,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusPill: radiusPill ?? this.radiusPill,
      cardElevationUnread: cardElevationUnread ?? this.cardElevationUnread,
      cardElevationRead: cardElevationRead ?? this.cardElevationRead,
      iconBoxSize: iconBoxSize ?? this.iconBoxSize,
      badgeDotSize: badgeDotSize ?? this.badgeDotSize,
      minTapTarget: minTapTarget ?? this.minTapTarget,
    );
  }

  @override
  AppSpacingTheme lerp(ThemeExtension<AppSpacingTheme>? other, double t) {
    if (other is! AppSpacingTheme) return this;
    return AppSpacingTheme(
      xs: lerpDouble(xs, other.xs, t) ?? xs,
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      xl: lerpDouble(xl, other.xl, t) ?? xl,
      xxl: lerpDouble(xxl, other.xxl, t) ?? xxl,
      xxxl: lerpDouble(xxxl, other.xxxl, t) ?? xxxl,
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t) ?? radiusSm,
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t) ?? radiusMd,
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t) ?? radiusLg,
      radiusPill: lerpDouble(radiusPill, other.radiusPill, t) ?? radiusPill,
      cardElevationUnread:
          lerpDouble(cardElevationUnread, other.cardElevationUnread, t) ??
          cardElevationUnread,
      cardElevationRead:
          lerpDouble(cardElevationRead, other.cardElevationRead, t) ??
          cardElevationRead,
      iconBoxSize: lerpDouble(iconBoxSize, other.iconBoxSize, t) ?? iconBoxSize,
      badgeDotSize:
          lerpDouble(badgeDotSize, other.badgeDotSize, t) ?? badgeDotSize,
      minTapTarget:
          lerpDouble(minTapTarget, other.minTapTarget, t) ?? minTapTarget,
    );
  }
}

/// Semantic color tokens for read/unread notice states, shimmer placeholders,
/// empty/error illustrations, and rollback snackbars.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.unreadCardBackground,
    required this.readCardBackground,
    required this.unreadCardBorder,
    required this.readCardBorder,
    required this.unreadTitleColor,
    required this.readTitleColor,
    required this.unreadMetaColor,
    required this.readMetaColor,
    required this.unreadBadgeBackground,
    required this.unreadBadgeForeground,
    required this.unreadDotColor,
    required this.iconContainerUnread,
    required this.iconContainerRead,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.emptyIconCircleBackground,
    required this.errorIconCircleBackground,
    required this.snackbarBackground,
    required this.snackbarForeground,
    required this.snackbarAction,
  });

  static const AppSemanticColors light = AppSemanticColors(
    unreadCardBackground: AppColors.lightSurface,
    readCardBackground: AppColors.lightSurfaceMuted,
    unreadCardBorder: AppColors.lightBorderUnread,
    readCardBorder: AppColors.lightBorderRead,
    unreadTitleColor: AppColors.deepSlate,
    readTitleColor: AppColors.lightTextMuted,
    unreadMetaColor: AppColors.lightTextSecondary,
    readMetaColor: AppColors.lightTextMuted,
    unreadBadgeBackground: AppColors.primaryTintLight,
    unreadBadgeForeground: AppColors.primary,
    unreadDotColor: AppColors.error,
    iconContainerUnread: AppColors.primaryTintLight,
    iconContainerRead: AppColors.lightBorderRead,
    shimmerBase: AppColors.lightShimmerBase,
    shimmerHighlight: AppColors.lightShimmerHighlight,
    emptyIconCircleBackground: AppColors.primaryTintLight,
    errorIconCircleBackground: AppColors.lightErrorTint,
    snackbarBackground: AppColors.lightSnackbarBg,
    snackbarForeground: AppColors.lightBackground,
    snackbarAction: AppColors.lightSnackbarAction,
  );

  static const AppSemanticColors dark = AppSemanticColors(
    unreadCardBackground: AppColors.darkSurfaceUnread,
    readCardBackground: AppColors.darkSurfaceRead,
    unreadCardBorder: AppColors.darkBorderUnread,
    readCardBorder: AppColors.darkBorderRead,
    unreadTitleColor: AppColors.darkTextPrimary,
    readTitleColor: AppColors.darkTextMuted,
    unreadMetaColor: AppColors.darkTextSecondary,
    readMetaColor: AppColors.darkTextMuted,
    unreadBadgeBackground: AppColors.darkPrimaryTint,
    unreadBadgeForeground: AppColors.darkPrimary,
    unreadDotColor: AppColors.darkError,
    iconContainerUnread: AppColors.darkPrimaryTint,
    iconContainerRead: AppColors.darkBorderRead,
    shimmerBase: AppColors.darkShimmerBase,
    shimmerHighlight: AppColors.darkShimmerHighlight,
    emptyIconCircleBackground: AppColors.darkPrimaryTint,
    errorIconCircleBackground: AppColors.darkErrorTint,
    snackbarBackground: AppColors.darkSnackbarBg,
    snackbarForeground: AppColors.darkTextPrimary,
    snackbarAction: AppColors.darkSnackbarAction,
  );

  final Color unreadCardBackground;
  final Color readCardBackground;
  final Color unreadCardBorder;
  final Color readCardBorder;
  final Color unreadTitleColor;
  final Color readTitleColor;
  final Color unreadMetaColor;
  final Color readMetaColor;
  final Color unreadBadgeBackground;
  final Color unreadBadgeForeground;
  final Color unreadDotColor;
  final Color iconContainerUnread;
  final Color iconContainerRead;
  final Color shimmerBase;
  final Color shimmerHighlight;
  final Color emptyIconCircleBackground;
  final Color errorIconCircleBackground;
  final Color snackbarBackground;
  final Color snackbarForeground;
  final Color snackbarAction;

  @override
  AppSemanticColors copyWith({
    Color? unreadCardBackground,
    Color? readCardBackground,
    Color? unreadCardBorder,
    Color? readCardBorder,
    Color? unreadTitleColor,
    Color? readTitleColor,
    Color? unreadMetaColor,
    Color? readMetaColor,
    Color? unreadBadgeBackground,
    Color? unreadBadgeForeground,
    Color? unreadDotColor,
    Color? iconContainerUnread,
    Color? iconContainerRead,
    Color? shimmerBase,
    Color? shimmerHighlight,
    Color? emptyIconCircleBackground,
    Color? errorIconCircleBackground,
    Color? snackbarBackground,
    Color? snackbarForeground,
    Color? snackbarAction,
  }) {
    return AppSemanticColors(
      unreadCardBackground: unreadCardBackground ?? this.unreadCardBackground,
      readCardBackground: readCardBackground ?? this.readCardBackground,
      unreadCardBorder: unreadCardBorder ?? this.unreadCardBorder,
      readCardBorder: readCardBorder ?? this.readCardBorder,
      unreadTitleColor: unreadTitleColor ?? this.unreadTitleColor,
      readTitleColor: readTitleColor ?? this.readTitleColor,
      unreadMetaColor: unreadMetaColor ?? this.unreadMetaColor,
      readMetaColor: readMetaColor ?? this.readMetaColor,
      unreadBadgeBackground:
          unreadBadgeBackground ?? this.unreadBadgeBackground,
      unreadBadgeForeground:
          unreadBadgeForeground ?? this.unreadBadgeForeground,
      unreadDotColor: unreadDotColor ?? this.unreadDotColor,
      iconContainerUnread: iconContainerUnread ?? this.iconContainerUnread,
      iconContainerRead: iconContainerRead ?? this.iconContainerRead,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      emptyIconCircleBackground:
          emptyIconCircleBackground ?? this.emptyIconCircleBackground,
      errorIconCircleBackground:
          errorIconCircleBackground ?? this.errorIconCircleBackground,
      snackbarBackground: snackbarBackground ?? this.snackbarBackground,
      snackbarForeground: snackbarForeground ?? this.snackbarForeground,
      snackbarAction: snackbarAction ?? this.snackbarAction,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      unreadCardBackground:
          Color.lerp(unreadCardBackground, other.unreadCardBackground, t) ??
          unreadCardBackground,
      readCardBackground:
          Color.lerp(readCardBackground, other.readCardBackground, t) ??
          readCardBackground,
      unreadCardBorder:
          Color.lerp(unreadCardBorder, other.unreadCardBorder, t) ??
          unreadCardBorder,
      readCardBorder:
          Color.lerp(readCardBorder, other.readCardBorder, t) ?? readCardBorder,
      unreadTitleColor:
          Color.lerp(unreadTitleColor, other.unreadTitleColor, t) ??
          unreadTitleColor,
      readTitleColor:
          Color.lerp(readTitleColor, other.readTitleColor, t) ?? readTitleColor,
      unreadMetaColor:
          Color.lerp(unreadMetaColor, other.unreadMetaColor, t) ??
          unreadMetaColor,
      readMetaColor:
          Color.lerp(readMetaColor, other.readMetaColor, t) ?? readMetaColor,
      unreadBadgeBackground:
          Color.lerp(unreadBadgeBackground, other.unreadBadgeBackground, t) ??
          unreadBadgeBackground,
      unreadBadgeForeground:
          Color.lerp(unreadBadgeForeground, other.unreadBadgeForeground, t) ??
          unreadBadgeForeground,
      unreadDotColor:
          Color.lerp(unreadDotColor, other.unreadDotColor, t) ?? unreadDotColor,
      iconContainerUnread:
          Color.lerp(iconContainerUnread, other.iconContainerUnread, t) ??
          iconContainerUnread,
      iconContainerRead:
          Color.lerp(iconContainerRead, other.iconContainerRead, t) ??
          iconContainerRead,
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t) ?? shimmerBase,
      shimmerHighlight:
          Color.lerp(shimmerHighlight, other.shimmerHighlight, t) ??
          shimmerHighlight,
      emptyIconCircleBackground:
          Color.lerp(
            emptyIconCircleBackground,
            other.emptyIconCircleBackground,
            t,
          ) ??
          emptyIconCircleBackground,
      errorIconCircleBackground:
          Color.lerp(
            errorIconCircleBackground,
            other.errorIconCircleBackground,
            t,
          ) ??
          errorIconCircleBackground,
      snackbarBackground:
          Color.lerp(snackbarBackground, other.snackbarBackground, t) ??
          snackbarBackground,
      snackbarForeground:
          Color.lerp(snackbarForeground, other.snackbarForeground, t) ??
          snackbarForeground,
      snackbarAction:
          Color.lerp(snackbarAction, other.snackbarAction, t) ?? snackbarAction,
    );
  }
}

/// Ergonomic theme accessors on [BuildContext].
extension AppThemeContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;
  AppSpacingTheme get spacing =>
      theme.extension<AppSpacingTheme>() ?? AppSpacingTheme.standard;
  AppSemanticColors get semanticColors =>
      theme.extension<AppSemanticColors>() ??
      (theme.brightness == Brightness.dark
          ? AppSemanticColors.dark
          : AppSemanticColors.light);
}
