import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/localization/app_locales.dart';
import 'package:notice_101/core/theme/theme_mode_provider.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_exception.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_debug_controls.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_providers.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:notice_101/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestDebugControls implements NoticeDebugControls {
  bool _armed = false;
  void Function(bool isArmed)? _listener;

  @override
  bool get failNextRequestOnce => _armed;

  @override
  set failNextRequestOnce(bool value) {
    if (_armed == value) return;
    _armed = value;
    _listener?.call(value);
  }

  @override
  void setOnFailNextRequestOnceChanged(void Function(bool isArmed)? listener) {
    _listener = listener;
  }
}

class _TestNoticeRepository implements NoticeRepository {
  _TestNoticeRepository({required List<Notice> seed, this.debugControls})
    : _notices = List<Notice>.from(seed);

  final List<Notice> _notices;
  final _TestDebugControls? debugControls;

  Completer<void>? getCompleter;
  NoticeException? nextGetError;

  @override
  Future<List<Notice>> getNotices({
    bool unreadOnly = false,
    bool isInitialLoad = false,
  }) async {
    if (getCompleter != null) {
      final completer = getCompleter!;
      getCompleter = null;
      await completer.future;
    }

    if (debugControls?.failNextRequestOnce == true) {
      debugControls!.failNextRequestOnce = false;
      throw const NoticeException.server('Debug fail GET');
    }

    if (nextGetError != null) {
      final error = nextGetError!;
      nextGetError = null;
      throw error;
    }

    return _notices
        .where((n) => !unreadOnly || !n.isRead)
        .toList(growable: false);
  }

  @override
  Future<Notice> markAsRead(String id) async {
    if (debugControls?.failNextRequestOnce == true) {
      debugControls!.failNextRequestOnce = false;
      throw const NoticeException.server('Debug fail POST read');
    }

    final idx = _notices.indexWhere((n) => n.id == id);
    if (idx == -1) throw const NoticeException.notFound();
    _notices[idx] = _notices[idx].copyWith(isRead: true);
    return _notices[idx];
  }

  @override
  Future<Notice> markAsUnread(String id) async {
    if (debugControls?.failNextRequestOnce == true) {
      debugControls!.failNextRequestOnce = false;
      throw const NoticeException.server('Debug fail POST unread');
    }

    final idx = _notices.indexWhere((n) => n.id == id);
    if (idx == -1) throw const NoticeException.notFound();
    _notices[idx] = _notices[idx].copyWith(isRead: false);
    return _notices[idx];
  }

  @override
  Future<int> markAllAsRead() async {
    if (debugControls?.failNextRequestOnce == true) {
      debugControls!.failNextRequestOnce = false;
      throw const NoticeException.server('Debug fail POST read-all');
    }

    var count = 0;
    for (var i = 0; i < _notices.length; i++) {
      if (!_notices[i].isRead) {
        _notices[i] = _notices[i].copyWith(isRead: true);
        count++;
      }
    }
    return count;
  }

  @override
  Future<void> resetMockData() async {}
}

List<Notice> _sampleNotices({bool allRead = false}) {
  final now = DateTime.now();
  return <Notice>[
    Notice(
      id: 'n_001',
      category: NoticeCategory.exams,
      titleEn: 'Exam routine published',
      titleBn: 'পরীক্ষার রুটিন প্রকাশিত হয়েছে',
      bodyEn: 'Check your HSC exam routine and room assignment.',
      bodyBn: 'আপনার এইচএসসি পরীক্ষার রুটিন ও কক্ষ নম্বর দেখে নিন।',
      publishedAt: now.subtract(const Duration(hours: 2)),
      isRead: allRead,
      attachmentUrl: 'https://10minuteschool.com/academic/',
      attachmentLabelEn: 'View Exam Routine',
      attachmentLabelBn: 'রুটিন দেখুন',
    ),
    Notice(
      id: 'n_002',
      category: NoticeCategory.classes,
      titleEn: 'New live class added',
      titleBn: 'নতুন লাইভ ক্লাস যুক্ত হয়েছে',
      bodyEn: 'Tomorrow Physics live class starts at 8 PM.',
      bodyBn: 'আগামীকাল রাত ৮টায় পদার্থবিজ্ঞান লাইভ ক্লাস শুরু হবে।',
      publishedAt: now.subtract(const Duration(days: 1)),
      isRead: allRead,
    ),
    Notice(
      id: 'n_003',
      category: NoticeCategory.general,
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'School remains closed on Monday.',
      bodyBn: 'সোমবার স্কুল বন্ধ থাকবে।',
      publishedAt: now.subtract(const Duration(days: 3)),
      isRead: true,
    ),
  ];
}

class _InMemoryTranslationLoader extends AssetLoader {
  const _InMemoryTranslationLoader(this._translations);

  final Map<String, Map<String, dynamic>> _translations;

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return _translations[locale.languageCode];
  }
}

void main() {
  late SharedPreferences prefs;
  late _InMemoryTranslationLoader translationLoader;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await EasyLocalization.ensureInitialized();
    prefs = await SharedPreferences.getInstance();

    final enMap = jsonDecode(
      File('assets/translations/en.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final bnMap = jsonDecode(
      File('assets/translations/bn.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    translationLoader = _InMemoryTranslationLoader(
      <String, Map<String, dynamic>>{'en': enMap, 'bn': bnMap},
    );
  });

  Future<void> pumpApp(
    WidgetTester tester, {
    required NoticeRepository repository,
    NoticeDebugControls? debugControls,
    Size viewportSize = const Size(412, 892),
    double textScale = 1.0,
    Locale startLocale = AppLocales.english,
  }) async {
    tester.view.physicalSize = viewportSize;
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(() {
      tester.view.reset();
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    });

    await prefs.clear();

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: AppLocales.supportedLocales,
        path: AppLocales.translationsPath,
        fallbackLocale: AppLocales.fallbackLocale,
        startLocale: startLocale,
        saveLocale: false,
        assetLoader: translationLoader,
        child: ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            noticeRepositoryProvider.overrideWithValue(repository),
            noticeDebugControlsProvider.overrideWithValue(debugControls),
          ],
          child: const Notice101App(),
        ),
      ),
    );
  }

  group('Required screen states (Loading, Empty, Unread Empty, Error)', () {
    testWidgets(
      'shows Shimmer skeleton while loading and replaces with notices',
      (tester) async {
        final completer = Completer<void>();
        final repo = _TestNoticeRepository(seed: _sampleNotices())
          ..getCompleter = completer;

        await pumpApp(tester, repository: repo);
        await tester.pump(const Duration(milliseconds: 50));

        expect(find.byType(NoticeSkeletonList), findsOneWidget);

        completer.complete();
        await tester.pumpAndSettle();

        expect(find.byType(NoticeSkeletonList), findsNothing);
        expect(find.text('Exam routine published'), findsOneWidget);
        expect(find.text('New live class added'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'shows friendly "No notices yet" empty state when feed is empty',
      (tester) async {
        final repo = _TestNoticeRepository(seed: const <Notice>[]);

        await pumpApp(tester, repository: repo);
        await tester.pumpAndSettle();

        expect(find.text('No notices yet'), findsOneWidget);
        expect(
          find.text('New notices from your school show up here'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'shows "You\'re all caught up" when Unread filter has zero unread notices',
      (tester) async {
        final repo = _TestNoticeRepository(seed: _sampleNotices(allRead: true));

        await pumpApp(tester, repository: repo);
        await tester.pumpAndSettle();

        // Mark all read should be disabled when unreadCount == 0
        final markAllButton = tester.widget<TextButton>(
          find.byKey(const ValueKey<String>('mark_all_read_button')),
        );
        expect(markAllButton.onPressed, isNull);

        await tester.tap(
          find.byKey(const ValueKey<String>('filter_chip_unread')),
        );
        await tester.pumpAndSettle();

        expect(find.text("You're all caught up"), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('shows Error state when offline and Retry recovers cleanly', (
      tester,
    ) async {
      final repo = _TestNoticeRepository(seed: _sampleNotices())
        ..nextGetError = const NoticeException.offline();

      await pumpApp(tester, repository: repo);
      await tester.pumpAndSettle();

      expect(find.text("Couldn't load notices"), findsOneWidget);
      expect(
        find.text("You're offline. Reconnect and try again."),
        findsOneWidget,
      );

      await tester.tap(
        find.byKey(const ValueKey<String>('error_retry_button')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Exam routine published'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('Core interactions, Optimistic Rollback & Bonus features', () {
    testWidgets(
      'tapping unread notice expands in place, shows attachment, and decrements unread badge',
      (tester) async {
        final repo = _TestNoticeRepository(seed: _sampleNotices());

        await pumpApp(tester, repository: repo);
        await tester.pumpAndSettle();

        // Initially 2 unread notices
        expect(
          find.descendant(
            of: find.byKey(const ValueKey<String>('unread_count_badge')),
            matching: find.text('2'),
          ),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey<String>('notice_new_badge_n_001')),
          findsOneWidget,
        );

        // Tap unread notice n_001 -> opens in place + marks read immediately
        await tester.tap(
          find.byKey(const ValueKey<String>('notice_card_tap_n_001')),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('notice_new_badge_n_001')),
          findsNothing,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey<String>('unread_count_badge')),
            matching: find.text('1'),
          ),
          findsOneWidget,
        );
        expect(
          find.text('Check your HSC exam routine and room assignment.'),
          findsOneWidget,
        );
        expect(find.text('View Exam Routine'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Debug Fail Switch triggers optimistic rollback snackbar and Retry succeeds',
      (tester) async {
        final debugControls = _TestDebugControls();
        final repo = _TestNoticeRepository(
          seed: _sampleNotices(),
          debugControls: debugControls,
        );

        await pumpApp(tester, repository: repo, debugControls: debugControls);
        await tester.pumpAndSettle();

        // Arm Debug Fail Switch
        await tester.tap(
          find.byKey(const ValueKey<String>('debug_fail_toggle_button')),
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey<String>('debug_armed_banner')),
          findsOneWidget,
        );

        // Tap unread notice n_001 -> save fails -> rolls back + snackbar with RETRY
        await tester.tap(
          find.byKey(const ValueKey<String>('notice_card_tap_n_001')),
        );
        await tester.pumpAndSettle();

        // Rolled back: New badge still present, unread count still 2, debug auto-reset
        expect(
          find.byKey(const ValueKey<String>('notice_new_badge_n_001')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey<String>('debug_armed_banner')),
          findsNothing,
        );
        expect(find.text("Couldn't mark as read"), findsOneWidget);
        expect(find.text('RETRY'), findsOneWidget);

        // Tap RETRY -> succeeds cleanly
        await tester.tap(find.text('RETRY'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('notice_new_badge_n_001')),
          findsNothing,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey<String>('unread_count_badge')),
            matching: find.text('1'),
          ),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Filter chips, Mark all read, and Swipe-to-toggle with Undo work smoothly',
      (tester) async {
        final repo = _TestNoticeRepository(seed: _sampleNotices());

        await pumpApp(tester, repository: repo);
        await tester.pumpAndSettle();

        // Filter by Exams
        await tester.tap(
          find.byKey(const ValueKey<String>('filter_chip_exams')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Exam routine published'), findsOneWidget);
        expect(find.text('Holiday notice'), findsNothing);

        // Back to All
        await tester.tap(find.byKey(const ValueKey<String>('filter_chip_all')));
        await tester.pumpAndSettle();

        // Swipe unread n_001 -> marks read + Undo snackbar
        await tester.drag(
          find.byKey(const ValueKey<String>('notice_dismissible_n_001')),
          const Offset(300, 0),
        );
        await tester.pumpAndSettle();

        expect(find.text('Marked as read'), findsOneWidget);
        expect(find.text('UNDO'), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('notice_new_badge_n_001')),
          findsNothing,
        );

        // Tap UNDO -> reverts back to unread
        await tester.tap(find.text('UNDO'));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey<String>('notice_new_badge_n_001')),
          findsOneWidget,
        );

        // Mark all read -> clears all unread badges
        await tester.tap(
          find.byKey(const ValueKey<String>('mark_all_read_button')),
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey<String>('unread_count_badge')),
          findsNothing,
        );
        expect(find.text('All read'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group(
    'Localization (EN/BN), Dark Mode & 320px Compact Screen Overflow Check',
    () {
      testWidgets(
        'switches between English/Bengali and Light/Dark with zero overflow on 320px screen',
        (tester) async {
          final debugControls = _TestDebugControls();
          final repo = _TestNoticeRepository(
            seed: _sampleNotices(),
            debugControls: debugControls,
          );

          await pumpApp(
            tester,
            repository: repo,
            debugControls: debugControls,
            viewportSize: const Size(320, 568),
            textScale: 1.3,
          );
          await tester.pumpAndSettle();

          expect(find.text('Notices'), findsOneWidget);
          expect(tester.takeException(), isNull);

          // Switch to Bengali
          await tester.tap(
            find.byKey(const ValueKey<String>('language_toggle_button')),
          );
          await tester.pumpAndSettle();

          expect(find.text('নোটিশসমূহ'), findsOneWidget);
          expect(find.text('পরীক্ষার রুটিন প্রকাশিত হয়েছে'), findsOneWidget);
          expect(tester.takeException(), isNull);

          // Switch to Dark Mode & arm Debug banner on 320px screen
          await tester.tap(
            find.byKey(const ValueKey<String>('theme_toggle_button')),
          );
          await tester.tap(
            find.byKey(const ValueKey<String>('debug_fail_toggle_button')),
          );
          await tester.pumpAndSettle();

          final scaffoldContext = tester.element(find.byType(Scaffold));
          expect(Theme.of(scaffoldContext).brightness, Brightness.dark);
          expect(
            find.byKey(const ValueKey<String>('debug_armed_banner')),
            findsOneWidget,
          );
          expect(tester.takeException(), isNull);
        },
      );
    },
  );
}
