import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme_extensions.dart';
import '../../domain/entities/notice_filter.dart';
import 'notice_time_formatter.dart';

/// Responsive wrapping filter chip bar (`All`, `Unread` with live unread count
/// badge, `Exams`, `Classes`, `General`) matching the calm wireframe aesthetic.
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.selectedFilter,
    required this.unreadCount,
    required this.onFilterSelected,
  });

  final NoticeFilter selectedFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final semanticColors = context.semanticColors;
    final languageCode = context.locale.languageCode;

    return Wrap(
      spacing: spacing.sm,
      runSpacing: spacing.sm,
      children: NoticeFilter.values
          .map((filter) {
            final isSelected = selectedFilter == filter;
            final isUnreadFilter = filter == NoticeFilter.unread;
            final labelText = NoticeDisplayHelper.filterLabel(filter);

            return ChoiceChip(
              key: ValueKey<String>('filter_chip_${filter.key}'),
              selected: isSelected,
              onSelected: (_) => onFilterSelected(filter),
              showCheckmark: false,
              selectedColor: colorScheme.primary,
              backgroundColor: colorScheme.surface,
              side: BorderSide(
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.outlineVariant,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(spacing.radiusPill),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: spacing.md,
                vertical: spacing.xs,
              ),
              visualDensity: VisualDensity.compact,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    labelText,
                    style: textTheme.labelLarge?.copyWith(
                      color: isSelected
                          ? colorScheme.onPrimary
                          : colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (isUnreadFilter && unreadCount > 0) ...<Widget>[
                    SizedBox(width: spacing.xs + 2),
                    Container(
                      key: const ValueKey<String>('unread_count_badge'),
                      padding: EdgeInsets.symmetric(
                        horizontal: spacing.xs + 2,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? colorScheme.onPrimary.withValues(alpha: 0.22)
                            : semanticColors.unreadBadgeBackground,
                        borderRadius: BorderRadius.circular(spacing.radiusPill),
                      ),
                      child: Text(
                        NoticeDisplayHelper.formatNumber(
                          unreadCount,
                          languageCode,
                        ),
                        style: textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: isSelected
                              ? colorScheme.onPrimary
                              : semanticColors.unreadBadgeForeground,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          })
          .toList(growable: false),
    );
  }
}
