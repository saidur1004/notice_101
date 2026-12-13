import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_exception.dart';
import '../../domain/entities/notice_filter.dart';

part 'notice_board_state.freezed.dart';

/// One-time UI feedback events emitted by `NoticesController` (rollback errors
/// with Retry action, or bonus swipe changes with Undo action).
///
/// Each event carries a monotonically increasing [eventId] so repeated identical
/// failures still trigger `ref.listen` cleanly.
@freezed
sealed class NoticeFeedbackEvent with _$NoticeFeedbackEvent {
  const NoticeFeedbackEvent._();

  const factory NoticeFeedbackEvent.markReadFailed({
    required int eventId,
    required String noticeId,
    required NoticeErrorType errorType,
  }) = MarkReadFailedEvent;

  const factory NoticeFeedbackEvent.markUnreadFailed({
    required int eventId,
    required String noticeId,
    required NoticeErrorType errorType,
  }) = MarkUnreadFailedEvent;

  const factory NoticeFeedbackEvent.markAllReadFailed({
    required int eventId,
    required NoticeErrorType errorType,
  }) = MarkAllReadFailedEvent;

  const factory NoticeFeedbackEvent.swipeReadChanged({
    required int eventId,
    required String noticeId,
    required bool markedAsRead,
  }) = SwipeReadChangedEvent;

  bool get isError => switch (this) {
    MarkReadFailedEvent() ||
    MarkUnreadFailedEvent() ||
    MarkAllReadFailedEvent() => true,
    SwipeReadChangedEvent() => false,
  };
}

/// Immutable presentation state for the single-screen Notice Board.
@freezed
abstract class NoticeBoardState with _$NoticeBoardState {
  const NoticeBoardState._();

  const factory NoticeBoardState({
    required List<Notice> allNotices,
    @Default(NoticeFilter.all) NoticeFilter selectedFilter,
    @Default(<String>{}) Set<String> expandedNoticeIds,
    @Default(<String>{}) Set<String> inFlightNoticeIds,
    @Default(false) bool isMarkingAllRead,
    @Default(false) bool isRefreshing,
    NoticeFeedbackEvent? feedbackEvent,
  }) = _NoticeBoardState;

  /// Notices visible under the currently active [selectedFilter].
  List<Notice> get filteredNotices =>
      allNotices.where(selectedFilter.matches).toList(growable: false);

  /// Total unread notices across the entire board (drives the unread badge).
  int get unreadCount => allNotices.where((notice) => !notice.isRead).length;

  /// Whether at least one notice is unread (controls `Mark all read` button).
  bool get hasUnread => unreadCount > 0;

  /// Whether the notice card for [id] is currently expanded in place.
  bool isExpanded(String id) => expandedNoticeIds.contains(id);

  /// Whether a mutation is currently in flight for notice [id].
  bool isInFlight(String id) => inFlightNoticeIds.contains(id);
}
