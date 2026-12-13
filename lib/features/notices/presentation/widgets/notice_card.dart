import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/localization/locale_keys.dart';
import '../../../../core/theme/app_theme_extensions.dart';
import '../../domain/entities/notice.dart';
import 'notice_time_formatter.dart';

/// Single notice item card featuring:
/// - Clear non-color unread differentiation (soft tint surface, left accent
///   strip, coral dot, bold title, `New` badge) vs faded read appearance.
/// - Smooth in-place expansion (`AnimatedSize` + `AnimatedCrossFade`) showing
///   full body copy and optional clickable Attachment Chip.
/// - Swipe-to-mark-read / swipe-to-mark-unread via `Dismissible` with
///   `confirmDismiss` returning `false` so the card stays stable while toggling.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isInFlight,
    required this.onTap,
    required this.onSwipeToggle,
    this.onAttachmentTap,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isInFlight;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggle;
  final ValueChanged<String>? onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final semanticColors = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final languageCode = context.locale.languageCode;

    final isUnread = !notice.isRead;
    final title = notice.localizedTitle(languageCode);
    final body = notice.localizedBody(languageCode);
    final relativeTime = NoticeDisplayHelper.formatRelativeTime(
      notice.publishedAt,
      languageCode: languageCode,
    );
    final categoryName = NoticeDisplayHelper.categoryLabel(notice.category);
    final attachmentLabel =
        notice.localizedAttachmentLabel(languageCode) ??
        LocaleKeys.attachmentOpen.tr();

    final cardColor = isUnread
        ? semanticColors.unreadCardBackground
        : semanticColors.readCardBackground;
    final borderColor = isUnread
        ? semanticColors.unreadCardBorder
        : semanticColors.readCardBorder;

    return Dismissible(
      key: ValueKey<String>('notice_dismissible_${notice.id}'),
      direction: DismissDirection.horizontal,
      confirmDismiss: (_) async {
        onSwipeToggle();
        return false;
      },
      background: _SwipeActionBackground(
        alignment: Alignment.centerLeft,
        isMarkingRead: isUnread,
      ),
      secondaryBackground: _SwipeActionBackground(
        alignment: Alignment.centerRight,
        isMarkingRead: isUnread,
      ),
      child: Semantics(
        button: true,
        label: isUnread
            ? '${LocaleKeys.badgeNew.tr()}: $title, $categoryName, $relativeTime'
            : '$title, $categoryName, $relativeTime',
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(spacing.radiusMd),
            border: Border.all(color: borderColor),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(spacing.radiusMd - 1),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                key: ValueKey<String>('notice_card_tap_${notice.id}'),
                onTap: onTap,
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      // Left accent indicator bar (visible on unread notices)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        width: isUnread ? spacing.xs : 0,
                        color: isUnread
                            ? colorScheme.primary
                            : Colors.transparent,
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(spacing.md + 2),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  _CategoryIconBox(
                                    category: notice.category,
                                    isUnread: isUnread,
                                  ),
                                  SizedBox(width: spacing.md),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Text(
                                          title,
                                          style: textTheme.titleSmall?.copyWith(
                                            fontWeight: isUnread
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                            color: isUnread
                                                ? semanticColors
                                                      .unreadTitleColor
                                                : semanticColors.readTitleColor,
                                          ),
                                          softWrap: true,
                                        ),
                                        SizedBox(height: spacing.xs),
                                        Text(
                                          '$relativeTime · $categoryName',
                                          style: textTheme.bodySmall?.copyWith(
                                            color: isUnread
                                                ? semanticColors.unreadMetaColor
                                                : semanticColors.readMetaColor,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: spacing.sm),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      if (isUnread)
                                        Container(
                                          key: ValueKey<String>(
                                            'notice_new_badge_${notice.id}',
                                          ),
                                          padding: EdgeInsets.symmetric(
                                            horizontal: spacing.sm,
                                            vertical: spacing.xs / 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: semanticColors
                                                .unreadBadgeBackground,
                                            borderRadius: BorderRadius.circular(
                                              spacing.radiusPill,
                                            ),
                                            border: Border.all(
                                              color: colorScheme.primary
                                                  .withValues(alpha: 0.25),
                                            ),
                                          ),
                                          child: Text(
                                            LocaleKeys.badgeNew.tr(),
                                            style: textTheme.labelMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w700,
                                                  color: semanticColors
                                                      .unreadBadgeForeground,
                                                ),
                                          ),
                                        ),
                                      SizedBox(height: spacing.xs),
                                      AnimatedRotation(
                                        turns: isExpanded ? 0.5 : 0.0,
                                        duration: const Duration(
                                          milliseconds: 220,
                                        ),
                                        child: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          size: spacing.xl,
                                          color: isUnread
                                              ? semanticColors.unreadMetaColor
                                              : semanticColors.readMetaColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              // Smooth in-place expansion for full body + attachment
                              AnimatedSize(
                                duration: const Duration(milliseconds: 240),
                                curve: Curves.easeOutCubic,
                                alignment: Alignment.topCenter,
                                child: AnimatedCrossFade(
                                  duration: const Duration(milliseconds: 200),
                                  crossFadeState: isExpanded
                                      ? CrossFadeState.showSecond
                                      : CrossFadeState.showFirst,
                                  firstChild: const SizedBox.shrink(),
                                  secondChild: Padding(
                                    padding: EdgeInsets.only(top: spacing.md),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Divider(height: 1, color: borderColor),
                                        SizedBox(height: spacing.md),
                                        Text(
                                          body,
                                          key: ValueKey<String>(
                                            'notice_body_${notice.id}',
                                          ),
                                          style: textTheme.bodyMedium?.copyWith(
                                            color: colorScheme.onSurface
                                                .withValues(alpha: 0.88),
                                          ),
                                        ),
                                        if (notice.hasAttachment) ...<Widget>[
                                          SizedBox(height: spacing.md),
                                          _AttachmentChip(
                                            key: ValueKey<String>(
                                              'notice_attachment_${notice.id}',
                                            ),
                                            label: attachmentLabel,
                                            onPressed: () {
                                              final url = notice.attachmentUrl;
                                              if (url != null) {
                                                onAttachmentTap?.call(url);
                                              }
                                            },
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final semanticColors = context.semanticColors;
    final colorScheme = context.colorScheme;

    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        Container(
          width: spacing.iconBoxSize,
          height: spacing.iconBoxSize,
          decoration: BoxDecoration(
            color: isUnread
                ? semanticColors.iconContainerUnread
                : semanticColors.iconContainerRead,
            borderRadius: BorderRadius.circular(spacing.radiusSm + 2),
          ),
          child: Icon(
            NoticeDisplayHelper.categoryIcon(category),
            size: spacing.xl,
            color: isUnread
                ? colorScheme.primary
                : semanticColors.readMetaColor,
          ),
        ),
        if (isUnread)
          Positioned(
            top: -2,
            right: -2,
            child: Container(
              width: spacing.badgeDotSize,
              height: spacing.badgeDotSize,
              decoration: BoxDecoration(
                color: semanticColors.unreadDotColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: semanticColors.unreadCardBackground,
                  width: 1.5,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return ActionChip(
      onPressed: onPressed,
      backgroundColor: colorScheme.primaryContainer,
      side: BorderSide(color: colorScheme.primary.withValues(alpha: 0.3)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(spacing.radiusPill),
      ),
      avatar: Icon(
        Icons.attach_file_rounded,
        size: spacing.lg,
        color: colorScheme.primary,
      ),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Flexible(
            child: Text(
              label,
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: spacing.xs),
          Icon(
            Icons.open_in_new_rounded,
            size: spacing.md + 2,
            color: colorScheme.primary,
          ),
        ],
      ),
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.alignment,
    required this.isMarkingRead,
  });

  final Alignment alignment;
  final bool isMarkingRead;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isLeft = alignment == Alignment.centerLeft;

    final backgroundColor = isMarkingRead
        ? colorScheme.primary
        : colorScheme.secondaryContainer;
    final foregroundColor = isMarkingRead
        ? colorScheme.onPrimary
        : colorScheme.onSecondaryContainer;
    final icon = isMarkingRead
        ? Icons.mark_email_read_outlined
        : Icons.mark_email_unread_outlined;
    final label = isMarkingRead
        ? LocaleKeys.swipeMarkRead.tr()
        : LocaleKeys.swipeMarkUnread.tr();

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.xl),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(spacing.radiusMd),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: isLeft
            ? <Widget>[
                Icon(icon, color: foregroundColor, size: spacing.xl),
                SizedBox(width: spacing.sm),
                Text(
                  label,
                  style: textTheme.labelLarge?.copyWith(color: foregroundColor),
                ),
              ]
            : <Widget>[
                Text(
                  label,
                  style: textTheme.labelLarge?.copyWith(color: foregroundColor),
                ),
                SizedBox(width: spacing.sm),
                Icon(icon, color: foregroundColor, size: spacing.xl),
              ],
      ),
    );
  }
}
