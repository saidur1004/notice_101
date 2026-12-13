import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_theme_extensions.dart';

/// Light and Dark Material 3 [ThemeData] definitions for Notice 101.
abstract final class AppTheme {
  static ThemeData get light => _buildTheme(
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.lightBackground,
      primaryContainer: AppColors.primaryTintLight,
      onPrimaryContainer: AppColors.deepSlate,
      secondary: AppColors.primary,
      onSecondary: AppColors.lightBackground,
      secondaryContainer: AppColors.primaryTintLight,
      onSecondaryContainer: AppColors.deepSlate,
      surface: AppColors.lightSurface,
      onSurface: AppColors.deepSlate,
      surfaceContainerHighest: AppColors.lightSurfaceMuted,
      onSurfaceVariant: AppColors.lightTextSecondary,
      outline: AppColors.lightBorderUnread,
      outlineVariant: AppColors.lightBorderRead,
      error: AppColors.error,
      onError: AppColors.lightBackground,
      errorContainer: AppColors.lightErrorTint,
      onErrorContainer: AppColors.deepSlate,
    ),
    scaffoldBackground: AppColors.lightBackground,
    semanticColors: AppSemanticColors.light,
  );

  static ThemeData get dark => _buildTheme(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.deepSlate,
      primaryContainer: AppColors.darkPrimaryTint,
      onPrimaryContainer: AppColors.darkTextPrimary,
      secondary: AppColors.darkPrimary,
      onSecondary: AppColors.deepSlate,
      secondaryContainer: AppColors.darkPrimaryTint,
      onSecondaryContainer: AppColors.darkTextPrimary,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkTextPrimary,
      surfaceContainerHighest: AppColors.darkSurfaceUnread,
      onSurfaceVariant: AppColors.darkTextSecondary,
      outline: AppColors.darkBorderUnread,
      outlineVariant: AppColors.darkBorderRead,
      error: AppColors.darkError,
      onError: AppColors.deepSlate,
      errorContainer: AppColors.darkErrorTint,
      onErrorContainer: AppColors.darkTextPrimary,
    ),
    scaffoldBackground: AppColors.darkBackground,
    semanticColors: AppSemanticColors.dark,
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required Color scaffoldBackground,
    required AppSemanticColors semanticColors,
  }) {
    const spacing = AppSpacingTheme.standard;

    final baseTextTheme = ThemeData(
      brightness: brightness,
      useMaterial3: true,
    ).textTheme;

    final textTheme = baseTextTheme.copyWith(
      headlineSmall: baseTextTheme.headlineSmall?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: colorScheme.onSurface,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: colorScheme.onSurface,
      ),
      titleSmall: baseTextTheme.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: colorScheme.onSurface,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: colorScheme.onSurfaceVariant,
      ),
      bodySmall: baseTextTheme.bodySmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: colorScheme.onSurfaceVariant,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
      labelMedium: baseTextTheme.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBackground,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleSpacing: spacing.lg,
      ),
      cardTheme: CardThemeData(
        color: semanticColors.unreadCardBackground,
        elevation: spacing.cardElevationRead,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusMd),
          side: BorderSide(color: semanticColors.unreadCardBorder),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surface,
        selectedColor: colorScheme.primary,
        disabledColor: colorScheme.surfaceContainerHighest,
        labelStyle: textTheme.labelLarge?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        secondaryLabelStyle: textTheme.labelLarge?.copyWith(
          color: colorScheme.onPrimary,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: spacing.md,
          vertical: spacing.xs,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusPill),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        showCheckmark: false,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          minimumSize: Size(0, spacing.minTapTarget - 4),
          padding: EdgeInsets.symmetric(
            horizontal: spacing.xl,
            vertical: spacing.sm,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(spacing.radiusPill),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          textStyle: textTheme.labelLarge,
          padding: EdgeInsets.symmetric(
            horizontal: spacing.sm,
            vertical: spacing.xs,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: semanticColors.snackbarBackground,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: semanticColors.snackbarForeground,
        ),
        actionTextColor: semanticColors.snackbarAction,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusMd),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: spacing.lg,
      ),
      extensions: <ThemeExtension<dynamic>>[spacing, semanticColors],
    );
  }
}
