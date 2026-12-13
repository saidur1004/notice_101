import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

/// Data Transfer Object matching the mock API JSON schema for a single notice.
@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  const factory NoticeDto({
    required String id,
    required String category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'published_at') required String publishedAt,
    @JsonKey(name: 'is_read') required bool isRead,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
    @JsonKey(name: 'attachment_label_en') String? attachmentLabelEn,
    @JsonKey(name: 'attachment_label_bn') String? attachmentLabelBn,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  /// Converts this DTO into an immutable [Notice] domain entity.
  ///
  /// Supports both full ISO-8601 timestamps (e.g. `2026-12-14T00:05:00+06:00`)
  /// and time-only starter strings (`HH:mm:ss`).
  Notice toDomain({DateTime? referenceNow}) {
    return Notice(
      id: id,
      category: NoticeCategory.fromApiValue(category),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      publishedAt: _parsePublishedAt(publishedAt, referenceNow: referenceNow),
      isRead: isRead,
      attachmentUrl: attachmentUrl,
      attachmentLabelEn: attachmentLabelEn,
      attachmentLabelBn: attachmentLabelBn,
    );
  }

  static DateTime _parsePublishedAt(String raw, {DateTime? referenceNow}) {
    final trimmed = raw.trim();
    final isoParsed = DateTime.tryParse(trimmed);
    if (isoParsed != null) {
      return isoParsed.toLocal();
    }

    final now = referenceNow ?? DateTime.now();
    final timeParts = trimmed.split(':');
    if (timeParts.length == 3) {
      final hour = int.tryParse(timeParts[0]);
      final minute = int.tryParse(timeParts[1]);
      final second = int.tryParse(timeParts[2]);
      if (hour != null && minute != null && second != null) {
        return DateTime(now.year, now.month, now.day, hour, minute, second);
      }
    }

    return now;
  }
}

/// Wrapper DTO for `GET /notices` and `GET /notices?filter=unread` responses.
@freezed
abstract class NoticesResponseDto with _$NoticesResponseDto {
  const factory NoticesResponseDto({
    @JsonKey(name: 'server_time') required String serverTime,
    required List<NoticeDto> notices,
  }) = _NoticesResponseDto;

  factory NoticesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticesResponseDtoFromJson(json);
}
