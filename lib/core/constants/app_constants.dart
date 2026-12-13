/// Application-wide constants for Notice 101.
abstract final class AppConstants {
  // Mock API timing
  static const Duration initialLoadDelay = Duration(seconds: 5);
  static const Duration refreshLoadDelay = Duration(milliseconds: 800);
  static const Duration mutationDelay = Duration(milliseconds: 500);
  static const Duration connectivityCheckTimeout = Duration(seconds: 2);

  // Mock API endpoints
  static const String baseUrl = 'https://mock.notice101.local';
  static const String noticesEndpoint = '/notices';
  static const String markAllReadEndpoint = '/notices/read-all';
  static const String filterQueryKey = 'filter';
  static const String filterUnreadQueryValue = 'unread';

  static String markNoticeReadEndpoint(String id) => '/notices/$id/read';
  static String markNoticeUnreadEndpoint(String id) => '/notices/$id/unread';

  // Local storage keys (SharedPreferences)
  static const String readNoticeIdsStorageKey = 'notice_101_read_ids_v1';
  static const String unreadOverrideIdsStorageKey =
      'notice_101_unread_override_ids_v1';
  static const String themeModeStorageKey = 'notice_101_theme_mode_v1';

  // Asset paths
  static const String translationsPath = 'assets/translations';
  static const String mockNoticesAssetPath = 'assets/mock/notices_mock.json';

  // Filter & category identifiers
  static const String filterAll = 'all';
  static const String filterUnread = 'unread';
  static const String categoryExams = 'exams';
  static const String categoryClasses = 'classes';
  static const String categoryGeneral = 'general';

  static const List<String> noticeCategories = <String>[
    categoryExams,
    categoryClasses,
    categoryGeneral,
  ];

  // Responsive layout & accessibility bounds
  static const double minTextScaleFactor = 0.85;
  static const double maxTextScaleFactor = 1.35;
  static const double maxContentWidth = 680.0;
}
