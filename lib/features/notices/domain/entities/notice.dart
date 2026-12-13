import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/constants/app_constants.dart';

part 'notice.freezed.dart';

/// Supported notice categories in Notice 101.
enum NoticeCategory {
  exams(AppConstants.categoryExams),
  classes(AppConstants.categoryClasses),
  general(AppConstants.categoryGeneral);

  const NoticeCategory(this.apiValue);

  final String apiValue;

  static NoticeCategory fromApiValue(String? raw) {
    final normalized = raw?.trim().toLowerCase();
    return switch (normalized) {
      AppConstants.categoryExams => NoticeCategory.exams,
      AppConstants.categoryClasses => NoticeCategory.classes,
      _ => NoticeCategory.general,
    };
  }
}

/// Core immutable domain entity representing a single student notice.
@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    String? attachmentUrl,
    String? attachmentLabelEn,
    String? attachmentLabelBn,
  }) = _Notice;

  /// Returns the localized title for [languageCode] (`'bn'` or `'en'`).
  String localizedTitle(String languageCode) {
    if (languageCode == 'bn' && titleBn.trim().isNotEmpty) {
      return titleBn;
    }
    return titleEn;
  }

  /// Returns the localized body text for [languageCode] (`'bn'` or `'en'`).
  String localizedBody(String languageCode) {
    if (languageCode == 'bn' && bodyBn.trim().isNotEmpty) {
      return bodyBn;
    }
    return bodyEn;
  }

  /// Returns the localized attachment label if present, or `null` to fall back
  /// to the generic translated label.
  String? localizedAttachmentLabel(String languageCode) {
    if (languageCode == 'bn' &&
        attachmentLabelBn != null &&
        attachmentLabelBn!.trim().isNotEmpty) {
      return attachmentLabelBn;
    }
    if (attachmentLabelEn != null && attachmentLabelEn!.trim().isNotEmpty) {
      return attachmentLabelEn;
    }
    return null;
  }

  /// Whether this notice has a valid attachment link.
  bool get hasAttachment =>
      attachmentUrl != null && attachmentUrl!.trim().isNotEmpty;
}
