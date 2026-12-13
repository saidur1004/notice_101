import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/localization/locale_keys.dart';
import '../../../../core/theme/app_theme_extensions.dart';

/// Friendly full-screen error state matching Wireframe 2 (Error State) with a
/// localized message (never raw exception text) and a primary `Retry` button.
class NoticeErrorState extends StatelessWidget {
  const NoticeErrorState({
    super.key,
    required this.isOffline,
    required this.onRetry,
  });

  final bool isOffline;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final semanticColors = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(spacing.xxl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: spacing.xxxl * 2.5,
                      height: spacing.xxxl * 2.5,
                      decoration: BoxDecoration(
                        color: semanticColors.errorIconCircleBackground,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isOffline
                            ? Icons.wifi_off_rounded
                            : Icons.warning_amber_rounded,
                        size: spacing.xxxl + spacing.sm,
                        color: colorScheme.error,
                      ),
                    ),
                    SizedBox(height: spacing.lg),
                    Text(
                      LocaleKeys.errorLoadTitle.tr(),
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: spacing.sm),
                    Text(
                      isOffline
                          ? LocaleKeys.errorOfflineSubtitle.tr()
                          : LocaleKeys.errorLoadSubtitle.tr(),
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: spacing.xl),
                    FilledButton(
                      key: const ValueKey<String>('error_retry_button'),
                      onPressed: onRetry,
                      child: Text(LocaleKeys.actionRetry.tr()),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
