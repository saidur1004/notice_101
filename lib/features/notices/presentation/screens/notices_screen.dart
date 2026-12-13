import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/localization/app_locales.dart';
import '../../../../core/localization/locale_keys.dart';
import '../../../../core/theme/app_theme_extensions.dart';
import '../../../../core/theme/theme_mode_provider.dart';

/// Placeholder single-screen Notice Board scaffold for Step 2.
/// Full notice list, mock API integration, optimistic updates, and states will
/// be implemented in Phases 3–6.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final semanticColors = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isBengali =
        context.locale.languageCode == AppLocales.bengali.languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          LocaleKeys.noticesTitle.tr(),
          style: textTheme.headlineSmall,
          overflow: TextOverflow.ellipsis,
        ),
        actions: <Widget>[
          Tooltip(
            message: LocaleKeys.languageSwitchTooltip.tr(),
            child: TextButton(
              onPressed: () {
                final nextLocale = isBengali
                    ? AppLocales.english
                    : AppLocales.bengali;
                context.setLocale(nextLocale);
              },
              child: Text(LocaleKeys.languageToggle.tr()),
            ),
          ),
          IconButton(
            tooltip: LocaleKeys.themeSwitchTooltip.tr(),
            onPressed: () {
              ref
                  .read(themeModeControllerProvider.notifier)
                  .toggleTheme(MediaQuery.platformBrightnessOf(context));
            },
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              color: colorScheme.onSurface,
            ),
          ),
          SizedBox(width: spacing.xs),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(spacing.xxl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    width: spacing.xxxl * 2.5,
                    height: spacing.xxxl * 2.5,
                    decoration: BoxDecoration(
                      color: semanticColors.emptyIconCircleBackground,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.campaign_rounded,
                      size: spacing.xxxl + spacing.sm,
                      color: colorScheme.primary,
                    ),
                  ),
                  SizedBox(height: spacing.lg),
                  Text(
                    LocaleKeys.appTitle.tr(),
                    style: textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: spacing.sm),
                  Text(
                    LocaleKeys.placeholderSubtitle.tr(),
                    style: textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
