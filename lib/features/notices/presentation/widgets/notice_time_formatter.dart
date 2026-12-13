import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/localization/locale_keys.dart';
import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_filter.dart';

/// Localization-aware display helpers for notice timestamps, categories,
/// filter chip labels, and category icons.
abstract final class NoticeDisplayHelper {
  /// Formats [publishedAt] relative to [now] (e.g. `"2h ago"`, `"Yesterday"`,
  /// `"Mon"` / `"২ ঘণ্টা আগে"`, `"গতকাল"`, `"সোম"`).
  static String formatRelativeTime(
    DateTime publishedAt, {
    required String languageCode,
    DateTime? now,
  }) {
    final reference = now ?? DateTime.now();
    final diff = reference.difference(publishedAt);

    if (diff.isNegative || diff.inMinutes < 1) {
      return LocaleKeys.timeJustNow.tr();
    }
    if (diff.inMinutes < 60) {
      return LocaleKeys.timeMinutesAgo.tr(
        args: <String>[_formatDigits(diff.inMinutes, languageCode)],
      );
    }
    if (diff.inHours < 24 && _isSameDay(reference, publishedAt)) {
      return LocaleKeys.timeHoursAgo.tr(
        args: <String>[_formatDigits(diff.inHours, languageCode)],
      );
    }

    final yesterday = DateTime(
      reference.year,
      reference.month,
      reference.day,
    ).subtract(const Duration(days: 1));
    if (_isSameDay(yesterday, publishedAt)) {
      return LocaleKeys.timeYesterday.tr();
    }

    if (diff.inDays < 7) {
      return _shortWeekday(publishedAt, languageCode);
    }

    return LocaleKeys.timeDaysAgo.tr(
      args: <String>[_formatDigits(diff.inDays, languageCode)],
    );
  }

  /// Formats an integer count using Bengali digits when [languageCode] is `bn`.
  static String formatNumber(int value, String languageCode) {
    return _formatDigits(value, languageCode);
  }

  static String categoryLabel(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => LocaleKeys.categoryExams.tr(),
      NoticeCategory.classes => LocaleKeys.categoryClasses.tr(),
      NoticeCategory.general => LocaleKeys.categoryGeneral.tr(),
    };
  }

  static String filterLabel(NoticeFilter filter) {
    return switch (filter) {
      NoticeFilter.all => LocaleKeys.filterAll.tr(),
      NoticeFilter.unread => LocaleKeys.filterUnread.tr(),
      NoticeFilter.exams => LocaleKeys.categoryExams.tr(),
      NoticeFilter.classes => LocaleKeys.categoryClasses.tr(),
      NoticeFilter.general => LocaleKeys.categoryGeneral.tr(),
    };
  }

  static IconData categoryIcon(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.description_rounded,
    };
  }

  static bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static String _shortWeekday(DateTime date, String languageCode) {
    try {
      return DateFormat.E(languageCode).format(date);
    } catch (_) {
      const enDays = <String>['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      const bnDays = <String>[
        'সোম',
        'মঙ্গল',
        'বুধ',
        'বৃহঃ',
        'শুক্র',
        'শনি',
        'রবি',
      ];
      final index = (date.weekday - 1).clamp(0, 6);
      return languageCode == 'bn' ? bnDays[index] : enDays[index];
    }
  }

  static String _formatDigits(int value, String languageCode) {
    final ascii = value.toString();
    if (languageCode != 'bn') return ascii;
    const bnDigits = <String>['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    final buffer = StringBuffer();
    for (var i = 0; i < ascii.length; i++) {
      final code = ascii.codeUnitAt(i) - 48;
      if (code >= 0 && code <= 9) {
        buffer.write(bnDigits[code]);
      } else {
        buffer.write(ascii[i]);
      }
    }
    return buffer.toString();
  }
}
