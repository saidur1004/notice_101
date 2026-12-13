import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/localization/app_locales.dart';
import '../../../../core/localization/locale_keys.dart';
import '../../../../core/theme/app_theme_extensions.dart';
import '../../../../core/theme/theme_mode_provider.dart';
import '../../domain/entities/notice_exception.dart';
import '../providers/notice_board_controller.dart';
import '../providers/notice_board_state.dart';
import '../providers/notice_providers.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_empty_state.dart';
import '../widgets/notice_error_state.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_skeleton_list.dart';
import '../widgets/notice_time_formatter.dart';

/// Single-screen student Notice Board (`Notice 101`).
///
/// Strictly imports only presentation providers, widgets, and domain entities
/// (zero imports from the data layer).
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final semanticColors = context.semanticColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageCode = context.locale.languageCode;
    final isBengali = languageCode == AppLocales.bengali.languageCode;

    final noticesAsync = ref.watch(noticesControllerProvider);
    final isDebugFailArmed = ref.watch(debugFailureControllerProvider);

    // Listen for one-time rollback error or swipe Undo events.
    ref.listen<AsyncValue<NoticeBoardState>>(noticesControllerProvider, (
      previous,
      next,
    ) {
      final prevEventId = previous?.value?.feedbackEvent?.eventId;
      final nextEvent = next.value?.feedbackEvent;
      if (nextEvent == null || nextEvent.eventId == prevEventId) return;

      _showFeedbackSnackBar(context, ref, nextEvent);
      ref.read(noticesControllerProvider.notifier).clearFeedbackEvent();
    });

    final loadedState = noticesAsync.value;
    final showMarkAllRead =
        noticesAsync.hasValue &&
        loadedState != null &&
        loadedState.allNotices.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          LocaleKeys.noticesTitle.tr(),
          style: textTheme.headlineSmall,
          overflow: TextOverflow.ellipsis,
        ),
        actions: <Widget>[
          // Compact one-shot Debug Fail Switch
          Tooltip(
            message: LocaleKeys.debugFailNextTooltip.tr(),
            child: IconButton(
              key: const ValueKey<String>('debug_fail_toggle_button'),
              visualDensity: VisualDensity.compact,
              onPressed: () {
                ref.read(debugFailureControllerProvider.notifier).toggle();
              },
              icon: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Icon(
                    isDebugFailArmed
                        ? Icons.bug_report_rounded
                        : Icons.bug_report_outlined,
                    color: isDebugFailArmed
                        ? colorScheme.error
                        : colorScheme.onSurfaceVariant,
                  ),
                  if (isDebugFailArmed)
                    Positioned(
                      top: -1,
                      right: -1,
                      child: Container(
                        width: spacing.badgeDotSize,
                        height: spacing.badgeDotSize,
                        decoration: BoxDecoration(
                          color: colorScheme.error,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          // Language Toggle (EN / বাং)
          Tooltip(
            message: LocaleKeys.languageSwitchTooltip.tr(),
            child: TextButton(
              key: const ValueKey<String>('language_toggle_button'),
              style: TextButton.styleFrom(
                minimumSize: Size(spacing.xxxl + spacing.sm, spacing.xxxl),
                padding: EdgeInsets.symmetric(horizontal: spacing.sm),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: () {
                final nextLocale = isBengali
                    ? AppLocales.english
                    : AppLocales.bengali;
                context.setLocale(nextLocale);
              },
              child: Text(LocaleKeys.languageToggle.tr()),
            ),
          ),
          // Theme Toggle (Light / Dark)
          IconButton(
            key: const ValueKey<String>('theme_toggle_button'),
            visualDensity: VisualDensity.compact,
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // Subtle dismissible banner only when Debug Fail Switch is armed
                if (isDebugFailArmed)
                  Container(
                    key: const ValueKey<String>('debug_armed_banner'),
                    margin: EdgeInsets.fromLTRB(
                      spacing.lg,
                      spacing.xs,
                      spacing.lg,
                      spacing.xs,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: spacing.md,
                      vertical: spacing.xs + 2,
                    ),
                    decoration: BoxDecoration(
                      color: semanticColors.errorIconCircleBackground,
                      borderRadius: BorderRadius.circular(spacing.radiusSm),
                      border: Border.all(
                        color: colorScheme.error.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      children: <Widget>[
                        Icon(
                          Icons.bug_report_rounded,
                          size: spacing.lg,
                          color: colorScheme.error,
                        ),
                        SizedBox(width: spacing.sm),
                        Expanded(
                          child: Text(
                            LocaleKeys.debugArmedBanner.tr(),
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onErrorContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                            foregroundColor: colorScheme.error,
                            minimumSize: Size.zero,
                            padding: EdgeInsets.symmetric(
                              horizontal: spacing.sm,
                              vertical: spacing.xs,
                            ),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: () {
                            ref
                                .read(debugFailureControllerProvider.notifier)
                                .setFailNextRequestOnce(false);
                          },
                          child: Text(LocaleKeys.debugTurnOff.tr()),
                        ),
                      ],
                    ),
                  ),

                // Main Async Body (Loading -> Shimmer, Error -> Retry, Data -> List/Empty)
                Expanded(
                  child: noticesAsync.when(
                    skipLoadingOnReload: false,
                    loading: () => const NoticeSkeletonList(),
                    error: (error, _) {
                      final isOffline =
                          error is NoticeException && error.isOffline;
                      return NoticeErrorState(
                        isOffline: isOffline,
                        onRetry: () {
                          ref
                              .read(noticesControllerProvider.notifier)
                              .retryLoad();
                        },
                      );
                    },
                    data: (boardState) {
                      final filtered = boardState.filteredNotices;
                      final unreadFormatted = NoticeDisplayHelper.formatNumber(
                        boardState.unreadCount,
                        languageCode,
                      );

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          // Sub-header: live unread summary + Mark all read action
                          if (showMarkAllRead)
                            Padding(
                              padding: EdgeInsets.fromLTRB(
                                spacing.lg,
                                spacing.xs,
                                spacing.lg,
                                spacing.xs,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Flexible(
                                    child: Text(
                                      boardState.hasUnread
                                          ? LocaleKeys.unreadCount.tr(
                                              args: <String>[unreadFormatted],
                                            )
                                          : LocaleKeys.statusAllRead.tr(),
                                      style: textTheme.bodySmall?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: boardState.hasUnread
                                            ? colorScheme.primary
                                            : semanticColors.readMetaColor,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  SizedBox(width: spacing.sm),
                                  Flexible(
                                    flex: 2,
                                    child: TextButton(
                                      key: const ValueKey<String>(
                                        'mark_all_read_button',
                                      ),
                                      onPressed:
                                          boardState.hasUnread &&
                                              !boardState.isMarkingAllRead
                                          ? () {
                                              ref
                                                  .read(
                                                    noticesControllerProvider
                                                        .notifier,
                                                  )
                                                  .markAllAsRead();
                                            }
                                          : null,
                                      child: Text(
                                        LocaleKeys.markAllRead.tr(),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.end,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          // Filter chips bar (All, Unread + badge, Exams, Classes, General)
                          if (boardState.allNotices.isNotEmpty)
                            Padding(
                              padding: EdgeInsets.fromLTRB(
                                spacing.lg,
                                spacing.xs,
                                spacing.lg,
                                spacing.sm,
                              ),
                              child: NoticeFilterBar(
                                selectedFilter: boardState.selectedFilter,
                                unreadCount: boardState.unreadCount,
                                onFilterSelected: (filter) {
                                  ref
                                      .read(noticesControllerProvider.notifier)
                                      .setFilter(filter);
                                },
                              ),
                            ),

                          // Pull-to-refresh list or empty state
                          Expanded(
                            child: RefreshIndicator(
                              color: colorScheme.primary,
                              onRefresh: () => ref
                                  .read(noticesControllerProvider.notifier)
                                  .refresh(),
                              child: filtered.isEmpty
                                  ? NoticeEmptyState(
                                      filter: boardState.selectedFilter,
                                      hasAnyNotices:
                                          boardState.allNotices.isNotEmpty,
                                    )
                                  : ListView.separated(
                                      key: const ValueKey<String>(
                                        'notices_list_view',
                                      ),
                                      physics:
                                          const AlwaysScrollableScrollPhysics(),
                                      padding: EdgeInsets.fromLTRB(
                                        spacing.lg,
                                        spacing.sm,
                                        spacing.lg,
                                        spacing.xxl,
                                      ),
                                      itemCount: filtered.length,
                                      separatorBuilder: (_, _) =>
                                          SizedBox(height: spacing.md),
                                      itemBuilder: (context, index) {
                                        final notice = filtered[index];
                                        return NoticeCard(
                                          key: ValueKey<String>(
                                            'notice_card_${notice.id}',
                                          ),
                                          notice: notice,
                                          isExpanded: boardState.isExpanded(
                                            notice.id,
                                          ),
                                          isInFlight: boardState.isInFlight(
                                            notice.id,
                                          ),
                                          onTap: () {
                                            ref
                                                .read(
                                                  noticesControllerProvider
                                                      .notifier,
                                                )
                                                .toggleNoticeExpandAndRead(
                                                  notice.id,
                                                );
                                          },
                                          onSwipeToggle: () {
                                            ref
                                                .read(
                                                  noticesControllerProvider
                                                      .notifier,
                                                )
                                                .toggleReadWithUndo(notice.id);
                                          },
                                          onAttachmentTap: (url) =>
                                              _openAttachment(context, url),
                                        );
                                      },
                                    ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showFeedbackSnackBar(
    BuildContext context,
    WidgetRef ref,
    NoticeFeedbackEvent event,
  ) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;

    final controller = ref.read(noticesControllerProvider.notifier);

    late final String message;
    late final String actionLabel;
    late final VoidCallback onAction;

    switch (event) {
      case MarkReadFailedEvent(:final noticeId):
        message = LocaleKeys.errorMarkRead.tr();
        actionLabel = LocaleKeys.actionRetry.tr().toUpperCase();
        onAction = () => controller.retryMarkAsRead(noticeId);
      case MarkUnreadFailedEvent(:final noticeId):
        message = LocaleKeys.errorMarkUnread.tr();
        actionLabel = LocaleKeys.actionRetry.tr().toUpperCase();
        onAction = () => controller.retryMarkAsUnread(noticeId);
      case MarkAllReadFailedEvent():
        message = LocaleKeys.errorMarkAllRead.tr();
        actionLabel = LocaleKeys.actionRetry.tr().toUpperCase();
        onAction = () => controller.markAllAsRead();
      case SwipeReadChangedEvent(:final noticeId, :final markedAsRead):
        message = markedAsRead
            ? LocaleKeys.feedbackMarkedRead.tr()
            : LocaleKeys.feedbackMarkedUnread.tr();
        actionLabel = LocaleKeys.actionUndo.tr().toUpperCase();
        onAction = () =>
            controller.undoReadToggle(noticeId, revertToRead: !markedAsRead);
    }

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: SnackBarAction(label: actionLabel, onPressed: onAction),
        ),
      );
  }

  Future<void> _openAttachment(BuildContext context, String rawUrl) async {
    final uri = Uri.tryParse(rawUrl.trim());
    var launched = false;
    if (uri != null && (uri.scheme == 'https' || uri.scheme == 'http')) {
      try {
        launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (_) {
        launched = false;
      }
    }

    if (!launched && context.mounted) {
      ScaffoldMessenger.maybeOf(context)
        ?..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(LocaleKeys.attachmentOpenFailed.tr())),
        );
    }
  }
}
