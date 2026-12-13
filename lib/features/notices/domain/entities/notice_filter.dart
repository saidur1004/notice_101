import '../../../../core/constants/app_constants.dart';
import 'notice.dart';

/// Filter options displayed as filter chips on the Notice Board screen.
enum NoticeFilter {
  all(AppConstants.filterAll),
  unread(AppConstants.filterUnread),
  exams(AppConstants.categoryExams),
  classes(AppConstants.categoryClasses),
  general(AppConstants.categoryGeneral);

  const NoticeFilter(this.key);

  final String key;

  /// Returns the corresponding [NoticeCategory] for category-specific filters.
  NoticeCategory? get category => switch (this) {
    NoticeFilter.exams => NoticeCategory.exams,
    NoticeFilter.classes => NoticeCategory.classes,
    NoticeFilter.general => NoticeCategory.general,
    NoticeFilter.all || NoticeFilter.unread => null,
  };

  /// Whether this filter targets a specific notice category.
  bool get isCategoryFilter => category != null;

  /// Evaluates whether [notice] should be visible under this filter.
  bool matches(Notice notice) {
    return switch (this) {
      NoticeFilter.all => true,
      NoticeFilter.unread => !notice.isRead,
      NoticeFilter.exams => notice.category == NoticeCategory.exams,
      NoticeFilter.classes => notice.category == NoticeCategory.classes,
      NoticeFilter.general => notice.category == NoticeCategory.general,
    };
  }
}
