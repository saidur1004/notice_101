import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

/// Supported locales and localization asset path for Notice 101.
abstract final class AppLocales {
  static const Locale english = Locale('en');
  static const Locale bengali = Locale('bn');

  static const List<Locale> supportedLocales = <Locale>[english, bengali];

  static const Locale fallbackLocale = english;
  static const String translationsPath = AppConstants.translationsPath;
}
