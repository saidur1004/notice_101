import 'package:flutter/material.dart';

/// Design palette strictly grounded in the Notice 101 assessment brief:
/// Primary: #0891B2 | Soft Tint: #E6F6FA | Deep Slate: #0F2530 | Error: #E5484D
abstract final class AppColors {
  // Core brief palette
  static const Color primary = Color(0xFF0891B2);
  static const Color primaryTintLight = Color(0xFFE6F6FA);
  static const Color deepSlate = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);

  // Light mode neutrals & semantic tones
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceMuted = Color(0xFFF7FAFC);
  static const Color lightBorderUnread = Color(0xFFCCE7EE);
  static const Color lightBorderRead = Color(0xFFE5ECF0);
  static const Color lightTextSecondary = Color(0xFF4B6470);
  static const Color lightTextMuted = Color(0xFF8396A0);
  static const Color lightShimmerBase = Color(0xFFE4ECEF);
  static const Color lightShimmerHighlight = Color(0xFFF3F8FA);
  static const Color lightErrorTint = Color(0xFFFCE8E9);
  static const Color lightSnackbarBg = Color(0xFF0F2530);
  static const Color lightSnackbarAction = Color(0xFFFBBF24);

  // Dark mode surfaces & semantic tones derived from #0F2530 & #0891B2
  static const Color darkBackground = Color(0xFF0B1B24);
  static const Color darkSurface = Color(0xFF0F2530);
  static const Color darkSurfaceUnread = Color(0xFF133140);
  static const Color darkSurfaceRead = Color(0xFF0D202A);
  static const Color darkPrimary = Color(0xFF22B8D6);
  static const Color darkPrimaryTint = Color(0xFF153847);
  static const Color darkBorderUnread = Color(0xFF1E5066);
  static const Color darkBorderRead = Color(0xFF18313E);
  static const Color darkTextPrimary = Color(0xFFF0F8FA);
  static const Color darkTextSecondary = Color(0xFFA6C0CC);
  static const Color darkTextMuted = Color(0xFF6B8694);
  static const Color darkShimmerBase = Color(0xFF16303D);
  static const Color darkShimmerHighlight = Color(0xFF1F4252);
  static const Color darkError = Color(0xFFFF6B70);
  static const Color darkErrorTint = Color(0xFF3A1D22);
  static const Color darkSnackbarBg = Color(0xFF163544);
  static const Color darkSnackbarAction = Color(0xFFFCD34D);
}
