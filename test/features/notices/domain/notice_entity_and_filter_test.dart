import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/data/models/notice_dto.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';

void main() {
  group('Mock JSON dataset integrity (assets/mock/notices_mock.json)', () {
    test('contains 12 valid bilingual notices preserving n_001..n_005', () {
      final raw = File('assets/mock/notices_mock.json').readAsStringSync();
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final rawList = decoded['notices'] as List<dynamic>;

      expect(rawList, hasLength(12));

      final notices = rawList
          .cast<Map<String, dynamic>>()
          .map(NoticeDto.fromJson)
          .map((dto) => dto.toDomain())
          .toList();

      // Starter IDs preserved
      expect(
        notices.take(5).map((n) => n.id),
        equals(<String>['n_001', 'n_002', 'n_003', 'n_004', 'n_005']),
      );
      expect(notices.first.titleEn, 'Class rescheduled');
      expect(notices.first.titleBn, 'ক্লাসের সময় পরিবর্তন');

      // Balanced read / unread mix & bilingual text
      final unreadCount = notices.where((n) => !n.isRead).length;
      final readCount = notices.where((n) => n.isRead).length;
      expect(unreadCount, greaterThan(0));
      expect(readCount, greaterThan(0));

      for (final notice in notices) {
        expect(notice.titleEn.trim(), isNotEmpty);
        expect(notice.titleBn.trim(), isNotEmpty);
        expect(notice.bodyEn.trim(), isNotEmpty);
        expect(notice.bodyBn.trim(), isNotEmpty);
      }

      // Bonus attachments present on select notices
      expect(
        notices.where((n) => n.hasAttachment).length,
        greaterThanOrEqualTo(3),
      );
    });
  });

  group('NoticeDto & Notice localization helpers', () {
    test('parses ISO-8601 and HH:mm:ss timestamps cleanly', () {
      final isoDto = NoticeDto.fromJson(const <String, dynamic>{
        'id': 'n_iso',
        'category': 'exams',
        'title_en': 'Exam',
        'title_bn': 'পরীক্ষা',
        'body_en': 'Body EN',
        'body_bn': 'বডি বাংলা',
        'published_at': '2026-12-14T00:05:00+06:00',
        'is_read': false,
        'attachment_url': 'https://10minuteschool.com/',
        'attachment_label_en': 'Open PDF',
        'attachment_label_bn': 'পিডিএফ খুলুন',
      });

      final isoEntity = isoDto.toDomain();
      expect(isoEntity.category, NoticeCategory.exams);
      expect(isoEntity.localizedTitle('en'), 'Exam');
      expect(isoEntity.localizedTitle('bn'), 'পরীক্ষা');
      expect(isoEntity.localizedBody('en'), 'Body EN');
      expect(isoEntity.localizedBody('bn'), 'বডি বাংলা');
      expect(isoEntity.localizedAttachmentLabel('en'), 'Open PDF');
      expect(isoEntity.localizedAttachmentLabel('bn'), 'পিডিএফ খুলুন');
      expect(isoEntity.hasAttachment, isTrue);

      final referenceDate = DateTime(2026, 12, 14, 12, 0);
      final legacyTimeDto = NoticeDto.fromJson(const <String, dynamic>{
        'id': 'n_legacy',
        'category': 'classes',
        'title_en': 'Class',
        'title_bn': 'ক্লাস',
        'body_en': 'Body',
        'body_bn': 'বডি',
        'published_at': '09:45:00',
        'is_read': true,
      });

      final legacyEntity = legacyTimeDto.toDomain(referenceNow: referenceDate);
      expect(legacyEntity.publishedAt, DateTime(2026, 12, 14, 9, 45, 0));
      expect(legacyEntity.hasAttachment, isFalse);
    });
  });

  group('NoticeFilter matching', () {
    final unreadExam = Notice(
      id: '1',
      category: NoticeCategory.exams,
      titleEn: 'Exam',
      titleBn: 'পরীক্ষা',
      bodyEn: 'Body',
      bodyBn: 'বডি',
      publishedAt: DateTime(2026, 12, 14),
      isRead: false,
    );
    final readClass = unreadExam.copyWith(
      id: '2',
      category: NoticeCategory.classes,
      isRead: true,
    );

    test('evaluates all, unread, and category filters accurately', () {
      expect(NoticeFilter.all.matches(unreadExam), isTrue);
      expect(NoticeFilter.all.matches(readClass), isTrue);

      expect(NoticeFilter.unread.matches(unreadExam), isTrue);
      expect(NoticeFilter.unread.matches(readClass), isFalse);

      expect(NoticeFilter.exams.matches(unreadExam), isTrue);
      expect(NoticeFilter.exams.matches(readClass), isFalse);

      expect(NoticeFilter.classes.matches(readClass), isTrue);
      expect(NoticeFilter.general.matches(readClass), isFalse);
    });
  });
}
