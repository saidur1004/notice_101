import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/localization/locale_keys.dart';
import '../../../../core/theme/app_theme_extensions.dart';
import '../../domain/entities/notice_filter.dart';

/// Friendly empty state widget supporting:
/// - Empty feed (`"No notices yet"`)
/// - Unread filter empty (`"You're all caught up"`)
/// - Empty category filter
///
/// Wrapped in an `AlwaysScrollableScrollPhysics` scroll view so pull-to-refresh
/// stays active even when no notices are visible.
class NoticeEmptyState extends StatelessWidget {
  const NoticeEmptyState({
    super.key,
    required this.filter,
    required this.hasAnyNotices,
  });

  final NoticeFilter filter;
  final bool hasAnyNotices;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final semanticColors = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final bool isUnreadCaughtUp =
        hasAnyNotices && filter == NoticeFilter.unread;
    final bool isCategoryEmpty = hasAnyNotices && filter.isCategoryFilter;

    final IconData icon = isUnreadCaughtUp
        ? Icons.check_circle_outline_rounded
        : Icons.campaign_rounded;
    final String title = isUnreadCaughtUp
        ? LocaleKeys.emptyUnreadTitle.tr()
        : isCategoryEmpty
        ? LocaleKeys.emptyCategoryTitle.tr()
        : LocaleKeys.emptyAllTitle.tr();
    final String subtitle = isUnreadCaughtUp
        ? LocaleKeys.emptyUnreadSubtitle.tr()
        : isCategoryEmpty
        ? LocaleKeys.emptyCategorySubtitle.tr()
        : LocaleKeys.emptyAllSubtitle.tr();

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
                        color: semanticColors.emptyIconCircleBackground,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        icon,
                        size: spacing.xxxl + spacing.sm,
                        color: colorScheme.primary,
                      ),
                    ),
                    SizedBox(height: spacing.lg),
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: spacing.sm),
                    Text(
                      subtitle,
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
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
