import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_exception.dart';
import '../../domain/entities/notice_filter.dart';
import 'notice_board_state.dart';
import 'notice_providers.dart';

part 'notice_board_controller.g.dart';

/// Disables Riverpod 3's silent exponential-backoff auto-retry so deterministic
/// Error States (offline or one-shot Debug Fail Switch) remain visible until
/// the user explicitly taps Retry.
Duration? _disableAutoRetry(int retryCount, Object error) => null;

/// Main Riverpod `AsyncNotifier` orchestrating Notice 101 state:
/// - Initial fetch (`5s` delay for skeleton loading verification)
/// - Pull-to-refresh (`800ms` delay, keeping previous data visible while refreshing)
/// - Filter switching (`all`, `unread`, `exams`, `classes`, `general`)
/// - Expand-in-place + optimistic mark-as-read with double-tap protection and rollback
/// - Optimistic mark-all-read with partial rollback on failure
/// - Bonus swipe toggle read/unread with Undo snackbar event
@Riverpod(retry: _disableAutoRetry)
class NoticesController extends _$NoticesController {
  int _nextEventId = 0;

  @override
  Future<NoticeBoardState> build() async {
    final repository = ref.read(noticeRepositoryProvider);
    final notices = await repository.getNotices(isInitialLoad: true);
    return NoticeBoardState(allNotices: notices);
  }

  /// Retries loading from the full-screen Error State (uses fast refresh delay).
  Future<void> retryLoad() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(noticeRepositoryProvider);
      final notices = await repository.getNotices(isInitialLoad: false);
      return NoticeBoardState(allNotices: notices);
    });
  }

  /// Pull-to-refresh keeping existing notices visible while loading.
  ///
  /// If refresh fails (e.g. offline or Debug Fail Switch armed), transitions to
  /// `AsyncError` so the full Error State + Retry UI is displayed cleanly.
  Future<void> refresh() async {
    final current = state.value;
    if (current == null) {
      await retryLoad();
      return;
    }
    if (current.isRefreshing) return;

    state = AsyncData(current.copyWith(isRefreshing: true));

    try {
      final repository = ref.read(noticeRepositoryProvider);
      final notices = await repository.getNotices(isInitialLoad: false);
      if (!ref.mounted) return;

      final latest = state.value ?? current;
      final validIds = notices.map((n) => n.id).toSet();
      final retainedExpanded = latest.expandedNoticeIds
          .where(validIds.contains)
          .toSet();

      state = AsyncData(
        latest.copyWith(
          allNotices: notices,
          expandedNoticeIds: retainedExpanded,
          isRefreshing: false,
        ),
      );
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = AsyncError(error, stackTrace);
    }
  }

  /// Changes the active filter chip (`All`, `Unread`, `Exams`, `Classes`, `General`).
  void setFilter(NoticeFilter filter) {
    final current = state.value;
    if (current == null || current.selectedFilter == filter) return;
    state = AsyncData(current.copyWith(selectedFilter: filter));
  }

  /// Expands or collapses a notice card in place.
  ///
  /// When tapping an unread notice:
  /// 1. Expands the card and marks it read **optimistically** right away so the
  ///    unread badge counts down instantly.
  /// 2. Protects against rapid double taps via [NoticeBoardState.inFlightNoticeIds].
  /// 3. Persists via `repository.markAsRead(id)`. On failure, rolls back ONLY
  ///    that notice to unread and emits a [MarkReadFailedEvent] with Retry.
  Future<void> toggleNoticeExpandAndRead(String id) async {
    final current = state.value;
    if (current == null) return;

    // Double-tap protection while a mutation for this notice is already running.
    if (current.isInFlight(id)) return;

    final target = _findNotice(current.allNotices, id);
    if (target == null) return;

    final isCurrentlyExpanded = current.isExpanded(id);
    final updatedExpanded = Set<String>.from(current.expandedNoticeIds);
    if (isCurrentlyExpanded) {
      updatedExpanded.remove(id);
    } else {
      updatedExpanded.add(id);
    }

    // Already read (or a mark-all-read batch is in progress): only toggle UI.
    if (target.isRead || current.isMarkingAllRead) {
      state = AsyncData(current.copyWith(expandedNoticeIds: updatedExpanded));
      return;
    }

    // Unread notice tapped: ensure it opens in place, mark read optimistically,
    // and lock it in-flight until the save completes.
    updatedExpanded.add(id);
    final updatedInFlight = Set<String>.from(current.inFlightNoticeIds)
      ..add(id);
    final optimisticNotices = _replaceReadFlag(
      current.allNotices,
      id: id,
      isRead: true,
    );

    state = AsyncData(
      current.copyWith(
        allNotices: optimisticNotices,
        expandedNoticeIds: updatedExpanded,
        inFlightNoticeIds: updatedInFlight,
      ),
    );

    await _persistSingleReadStatus(
      id: id,
      targetIsRead: true,
      emitSwipeSuccess: false,
    );
  }

  /// Retries marking a notice as read after a failed optimistic save.
  Future<void> retryMarkAsRead(String id) async {
    await _runSingleOptimisticMutation(
      id: id,
      targetIsRead: true,
      emitSwipeSuccess: false,
    );
  }

  /// Retries marking a notice as unread after a failed optimistic save.
  Future<void> retryMarkAsUnread(String id) async {
    await _runSingleOptimisticMutation(
      id: id,
      targetIsRead: false,
      emitSwipeSuccess: false,
    );
  }

  /// Optimistically marks all unread notices as read (`unreadCount` -> 0).
  ///
  /// On save failure, performs a **partial rollback** restoring only the exact
  /// notices that were previously unread and emits [MarkAllReadFailedEvent].
  Future<void> markAllAsRead() async {
    final current = state.value;
    if (current == null || !current.hasUnread || current.isMarkingAllRead) {
      return;
    }

    final previouslyUnreadIds = current.allNotices
        .where((n) => !n.isRead)
        .map((n) => n.id)
        .toSet();

    final optimisticNotices = current.allNotices
        .map((n) => n.isRead ? n : n.copyWith(isRead: true))
        .toList(growable: false);

    state = AsyncData(
      current.copyWith(allNotices: optimisticNotices, isMarkingAllRead: true),
    );

    try {
      final repository = ref.read(noticeRepositoryProvider);
      await repository.markAllAsRead();
      if (!ref.mounted) return;

      final latest = state.value;
      if (latest == null) return;
      state = AsyncData(latest.copyWith(isMarkingAllRead: false));
    } catch (error) {
      if (!ref.mounted) return;
      final latest = state.value;
      if (latest == null) return;

      // Partial rollback: restore only the notices that were unread before.
      final rolledBackNotices = latest.allNotices
          .map(
            (n) => previouslyUnreadIds.contains(n.id)
                ? n.copyWith(isRead: false)
                : n,
          )
          .toList(growable: false);

      state = AsyncData(
        latest.copyWith(
          allNotices: rolledBackNotices,
          isMarkingAllRead: false,
          feedbackEvent: NoticeFeedbackEvent.markAllReadFailed(
            eventId: ++_nextEventId,
            errorType: _extractErrorType(error),
          ),
        ),
      );
    }
  }

  /// Bonus swipe action: toggles a notice's read/unread status optimistically,
  /// rolls back on failure, and emits a [SwipeReadChangedEvent] with Undo on
  /// success.
  Future<void> toggleReadWithUndo(String id) async {
    final current = state.value;
    if (current == null || current.isInFlight(id) || current.isMarkingAllRead) {
      return;
    }

    final target = _findNotice(current.allNotices, id);
    if (target == null) return;

    await _runSingleOptimisticMutation(
      id: id,
      targetIsRead: !target.isRead,
      emitSwipeSuccess: true,
    );
  }

  /// Executes the `UNDO` action from a swipe snackbar, reverting notice [id]
  /// back to [revertToRead].
  Future<void> undoReadToggle(String id, {required bool revertToRead}) async {
    await _runSingleOptimisticMutation(
      id: id,
      targetIsRead: revertToRead,
      emitSwipeSuccess: false,
    );
  }

  /// Clears the currently pending one-time [NoticeFeedbackEvent] once handled.
  void clearFeedbackEvent() {
    final current = state.value;
    if (current == null || current.feedbackEvent == null) return;
    state = AsyncData(current.copyWith(feedbackEvent: null));
  }

  Future<void> _runSingleOptimisticMutation({
    required String id,
    required bool targetIsRead,
    required bool emitSwipeSuccess,
  }) async {
    final current = state.value;
    if (current == null || current.isInFlight(id) || current.isMarkingAllRead) {
      return;
    }

    final target = _findNotice(current.allNotices, id);
    if (target == null) return;

    final updatedInFlight = Set<String>.from(current.inFlightNoticeIds)
      ..add(id);
    final optimisticNotices = _replaceReadFlag(
      current.allNotices,
      id: id,
      isRead: targetIsRead,
    );

    state = AsyncData(
      current.copyWith(
        allNotices: optimisticNotices,
        inFlightNoticeIds: updatedInFlight,
      ),
    );

    await _persistSingleReadStatus(
      id: id,
      targetIsRead: targetIsRead,
      emitSwipeSuccess: emitSwipeSuccess,
    );
  }

  Future<void> _persistSingleReadStatus({
    required String id,
    required bool targetIsRead,
    required bool emitSwipeSuccess,
  }) async {
    try {
      final repository = ref.read(noticeRepositoryProvider);
      if (targetIsRead) {
        await repository.markAsRead(id);
      } else {
        await repository.markAsUnread(id);
      }
      if (!ref.mounted) return;

      final latest = state.value;
      if (latest == null) return;

      final updatedInFlight = Set<String>.from(latest.inFlightNoticeIds)
        ..remove(id);

      state = AsyncData(
        latest.copyWith(
          inFlightNoticeIds: updatedInFlight,
          feedbackEvent: emitSwipeSuccess
              ? NoticeFeedbackEvent.swipeReadChanged(
                  eventId: ++_nextEventId,
                  noticeId: id,
                  markedAsRead: targetIsRead,
                )
              : latest.feedbackEvent,
        ),
      );
    } catch (error) {
      if (!ref.mounted) return;
      final latest = state.value;
      if (latest == null) return;

      final updatedInFlight = Set<String>.from(latest.inFlightNoticeIds)
        ..remove(id);
      final rolledBackNotices = _replaceReadFlag(
        latest.allNotices,
        id: id,
        isRead: !targetIsRead,
      );
      final errorType = _extractErrorType(error);

      state = AsyncData(
        latest.copyWith(
          allNotices: rolledBackNotices,
          inFlightNoticeIds: updatedInFlight,
          feedbackEvent: targetIsRead
              ? NoticeFeedbackEvent.markReadFailed(
                  eventId: ++_nextEventId,
                  noticeId: id,
                  errorType: errorType,
                )
              : NoticeFeedbackEvent.markUnreadFailed(
                  eventId: ++_nextEventId,
                  noticeId: id,
                  errorType: errorType,
                ),
        ),
      );
    }
  }

  Notice? _findNotice(List<Notice> notices, String id) {
    for (final notice in notices) {
      if (notice.id == id) return notice;
    }
    return null;
  }

  List<Notice> _replaceReadFlag(
    List<Notice> notices, {
    required String id,
    required bool isRead,
  }) {
    return notices
        .map((n) => n.id == id ? n.copyWith(isRead: isRead) : n)
        .toList(growable: false);
  }

  NoticeErrorType _extractErrorType(Object error) {
    if (error is NoticeException) return error.type;
    return NoticeErrorType.unknown;
  }
}
