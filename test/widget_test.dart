import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:notice_101/core/localization/app_locales.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/theme/theme_mode_provider.dart';
import 'package:notice_101/main.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('Notice101App renders cleanly on compact 320px screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: AppLocales.supportedLocales,
        path: AppLocales.translationsPath,
        fallbackLocale: AppLocales.fallbackLocale,
        child: ProviderScope(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
          child: const Notice101App(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('AppTheme light and dark register required ThemeExtensions', () {
    expect(AppTheme.light.extension<AppSpacingTheme>(), isNotNull);
    expect(AppTheme.light.extension<AppSemanticColors>(), isNotNull);
    expect(AppTheme.dark.extension<AppSpacingTheme>(), isNotNull);
    expect(AppTheme.dark.extension<AppSemanticColors>(), isNotNull);
  });
}
