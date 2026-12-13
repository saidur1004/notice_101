import '../entities/notice.dart';

/// Contract for fetching and updating student notices.
///
/// Presentation layer interacts exclusively with this interface (via Riverpod
/// providers) and never imports from the data layer.
abstract interface class NoticeRepository {
  /// Fetches notices from the data source.
  ///
  /// When [unreadOnly] is `true`, calls `GET /notices?filter=unread`.
  /// When [isInitialLoad] is `true`, uses the initial load delay (5 seconds)
  /// so skeleton loading can be cleanly verified.
  Future<List<Notice>> getNotices({
    bool unreadOnly = false,
    bool isInitialLoad = false,
  });

  /// Marks a single notice as read (`POST /notices/{id}/read`) and persists
  /// the read status locally upon success.
  Future<Notice> markAsRead(String id);

  /// Marks a single notice as unread (`POST /notices/{id}/unread`) for the
  /// swipe-to-unread bonus flow and persists the override locally upon success.
  Future<Notice> markAsUnread(String id);

  /// Marks all unread notices as read (`POST /notices/read-all`), persists
  /// all notice IDs locally upon success, and returns the updated count.
  Future<int> markAllAsRead();

  /// Clears locally persisted overrides and resets the mock API in-memory
  /// dataset back to the initial mock JSON state.
  Future<void> resetMockData();
}
