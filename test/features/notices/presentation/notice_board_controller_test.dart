import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_exception.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_debug_controls.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_board_controller.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_board_state.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_providers.dart';

class _FakeDebugControls implements NoticeDebugControls {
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

class _FakeNoticeRepository implements NoticeRepository {
  _FakeNoticeRepository({required List<Notice> seed, this.debugControls})
    : _notices = List<Notice>.from(seed);

  final List<Notice> _notices;
  final _FakeDebugControls? debugControls;

  int getNoticesCallCount = 0;
  bool? lastIsInitialLoad;
  int markAsReadCallCount = 0;
  int markAsUnreadCallCount = 0;
  int markAllAsReadCallCount = 0;

  Completer<void>? pendingGetCompleter;
  Completer<void>? pendingMarkReadCompleter;
  Completer<void>? pendingMarkUnreadCompleter;
  Completer<void>? pendingMarkAllCompleter;

  NoticeException? nextMarkReadError;
  NoticeException? nextMarkUnreadError;
  NoticeException? nextMarkAllError;

  @override
  Future<List<Notice>> getNotices({
    bool unreadOnly = false,
    bool isInitialLoad = false,
  }) async {
    getNoticesCallCount++;
    lastIsInitialLoad = isInitialLoad;

    if (pendingGetCompleter != null) {
      final completer = pendingGetCompleter!;
      pendingGetCompleter = null;
      await completer.future;
    }

    if (debugControls?.failNextRequestOnce == true) {
      debugControls!.failNextRequestOnce = false;
      throw const NoticeException.server('Debug failure on GET');
    }

    return _notices
        .where((n) => !unreadOnly || !n.isRead)
        .toList(growable: false);
  }

  @override
  Future<Notice> markAsRead(String id) async {
    markAsReadCallCount++;

    if (pendingMarkReadCompleter != null) {
      final completer = pendingMarkReadCompleter!;
      pendingMarkReadCompleter = null;
      await completer.future;
    }

    if (debugControls?.failNextRequestOnce == true) {
      debugControls!.failNextRequestOnce = false;
      throw const NoticeException.server('Debug failure on markAsRead');
    }

    if (nextMarkReadError != null) {
      final error = nextMarkReadError!;
      nextMarkReadError = null;
      throw error;
    }

    final idx = _notices.indexWhere((n) => n.id == id);
    if (idx == -1) throw const NoticeException.notFound();
    _notices[idx] = _notices[idx].copyWith(isRead: true);
    return _notices[idx];
  }

  @override
  Future<Notice> markAsUnread(String id) async {
    markAsUnreadCallCount++;

    if (pendingMarkUnreadCompleter != null) {
      final completer = pendingMarkUnreadCompleter!;
      pendingMarkUnreadCompleter = null;
      await completer.future;
    }

    if (nextMarkUnreadError != null) {
      final error = nextMarkUnreadError!;
      nextMarkUnreadError = null;
      throw error;
    }

    final idx = _notices.indexWhere((n) => n.id == id);
    if (idx == -1) throw const NoticeException.notFound();
    _notices[idx] = _notices[idx].copyWith(isRead: false);
    return _notices[idx];
  }

  @override
  Future<int> markAllAsRead() async {
    markAllAsReadCallCount++;

    if (pendingMarkAllCompleter != null) {
      final completer = pendingMarkAllCompleter!;
      pendingMarkAllCompleter = null;
      await completer.future;
    }

    if (nextMarkAllError != null) {
      final error = nextMarkAllError!;
      nextMarkAllError = null;
      throw error;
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

List<Notice> _seedNotices() {
  final baseTime = DateTime(2026, 12, 14, 10, 0);
  return <Notice>[
    Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: 'Math class moved to 5 PM.',
      bodyBn: 'গণিত ক্লাস ৫টায় হবে।',
      publishedAt: baseTime,
      isRead: false,
    ),
    Notice(
      id: 'n_002',
      category: NoticeCategory.general,
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Monday is off.',
      bodyBn: 'সোমবার ক্লাস বন্ধ।',
      publishedAt: baseTime.subtract(const Duration(hours: 2)),
      isRead: true,
    ),
    Notice(
      id: 'n_003',
      category: NoticeCategory.exams,
      titleEn: 'Exam reminder',
      titleBn: 'পরীক্ষার অনুস্মারক',
      bodyEn: 'Model Test 2 starts at 10 AM.',
      bodyBn: 'মডেল টেস্ট ২ সকাল ১০টায় শুরু।',
      publishedAt: baseTime.subtract(const Duration(hours: 4)),
      isRead: false,
    ),
    Notice(
      id: 'n_004',
      category: NoticeCategory.general,
      titleEn: 'App update',
      titleBn: 'অ্যাপ আপডেট',
      bodyEn: 'Update now.',
      bodyBn: 'এখনই আপডেট করুন।',
      publishedAt: baseTime.subtract(const Duration(days: 1)),
      isRead: true,
    ),
  ];
}

void main() {
  late _FakeDebugControls debugControls;
  late _FakeNoticeRepository repository;
  late ProviderContainer container;

  setUp(() {
    debugControls = _FakeDebugControls();
    repository = _FakeNoticeRepository(
      seed: _seedNotices(),
      debugControls: debugControls,
    );
    container = ProviderContainer(
      overrides: [
        noticeRepositoryProvider.overrideWithValue(repository),
        noticeDebugControlsProvider.overrideWithValue(debugControls),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  Future<NoticeBoardState> loadInitial() {
    return container.read(noticesControllerProvider.future);
  }

  group('Initial load & filter switching', () {
    test(
      'loads notices with isInitialLoad=true and computes unread counts',
      () async {
        final state = await loadInitial();

        expect(repository.getNoticesCallCount, 1);
        expect(repository.lastIsInitialLoad, isTrue);
        expect(state.allNotices, hasLength(4));
        expect(state.unreadCount, 2);
        expect(state.hasUnread, isTrue);
        expect(state.selectedFilter, NoticeFilter.all);
        expect(state.filteredNotices, hasLength(4));
      },
    );

    test(
      'switches across All, Unread, Exams, Classes, and General chips',
      () async {
        await loadInitial();
        final controller = container.read(noticesControllerProvider.notifier);

        controller.setFilter(NoticeFilter.unread);
        var current = container.read(noticesControllerProvider).requireValue;
        expect(current.filteredNotices.map((n) => n.id), ['n_001', 'n_003']);
        expect(current.unreadCount, 2);

        controller.setFilter(NoticeFilter.exams);
        current = container.read(noticesControllerProvider).requireValue;
        expect(current.filteredNotices.map((n) => n.id), ['n_003']);

        controller.setFilter(NoticeFilter.classes);
        current = container.read(noticesControllerProvider).requireValue;
        expect(current.filteredNotices.map((n) => n.id), ['n_001']);

        controller.setFilter(NoticeFilter.general);
        current = container.read(noticesControllerProvider).requireValue;
        expect(current.filteredNotices.map((n) => n.id), ['n_002', 'n_004']);

        controller.setFilter(NoticeFilter.all);
        current = container.read(noticesControllerProvider).requireValue;
        expect(current.filteredNotices, hasLength(4));
      },
    );
  });

  group('Optimistic mark-as-read, double-tap protection & rollback', () {
    test('expands in place and decrements unreadCount immediately before API resolves', () async {
      await loadInitial();
      final controller = container.read(noticesControllerProvider.notifier);
      final completer = Completer<void>();
      repository.pendingMarkReadCompleter = completer;

      final future = controller.toggleNoticeExpandAndRead('n_001');

      // Immediately after tap (while API is still in flight)
      var current = container.read(noticesControllerProvider).requireValue;
      expect(current.isExpanded('n_001'), isTrue);
      expect(current.isInFlight('n_001'), isTrue);
      expect(current.unreadCount, 1);
      expect(
        current.allNotices.firstWhere((n) => n.id == 'n_001').isRead,
        isTrue,
      );

      // Complete save
      completer.complete();
      await future;

      current = container.read(noticesControllerProvider).requireValue;
      expect(current.isInFlight('n_001'), isFalse);
      expect(current.unreadCount, 1);
      expect(repository.markAsReadCallCount, 1);

      // Tapping an already-read notice collapses it without calling API again
      await controller.toggleNoticeExpandAndRead('n_001');
      current = container.read(noticesControllerProvider).requireValue;
      expect(current.isExpanded('n_001'), isFalse);
      expect(repository.markAsReadCallCount, 1);
    });

    test(
      'protects against rapid double taps while save is in flight',
      () async {
        await loadInitial();
        final controller = container.read(noticesControllerProvider.notifier);
        final completer = Completer<void>();
        repository.pendingMarkReadCompleter = completer;

        final firstTap = controller.toggleNoticeExpandAndRead('n_001');
        final secondTap = controller.toggleNoticeExpandAndRead('n_001');

        completer.complete();
        await Future.wait(<Future<void>>[firstTap, secondTap]);

        expect(repository.markAsReadCallCount, 1);
        final current = container.read(noticesControllerProvider).requireValue;
        expect(current.isExpanded('n_001'), isTrue);
        expect(current.isInFlight('n_001'), isFalse);
      },
    );

    test('rolls back unread state on save failure, emits event, and Retry succeeds', () async {
      await loadInitial();
      final controller = container.read(noticesControllerProvider.notifier);
      final completer = Completer<void>();
      repository.pendingMarkReadCompleter = completer;
      repository.nextMarkReadError = const NoticeException.server(
        'Save failed',
      );

      final action = controller.toggleNoticeExpandAndRead('n_001');

      // Optimistically marked read right away
      expect(
        container.read(noticesControllerProvider).requireValue.unreadCount,
        1,
      );

      completer.complete();
      await action;

      // Rolled back cleanly after failure
      var current = container.read(noticesControllerProvider).requireValue;
      expect(current.unreadCount, 2);
      expect(
        current.allNotices.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );
      expect(current.isInFlight('n_001'), isFalse);
      expect(current.feedbackEvent, isA<MarkReadFailedEvent>());
      final event = current.feedbackEvent! as MarkReadFailedEvent;
      expect(event.noticeId, 'n_001');
      expect(event.errorType, NoticeErrorType.server);

      // Clear consumed event and invoke Retry
      controller.clearFeedbackEvent();
      expect(
        container.read(noticesControllerProvider).requireValue.feedbackEvent,
        isNull,
      );

      await controller.retryMarkAsRead('n_001');
      current = container.read(noticesControllerProvider).requireValue;
      expect(current.unreadCount, 1);
      expect(
        current.allNotices.firstWhere((n) => n.id == 'n_001').isRead,
        isTrue,
      );
    });
  });

  group('Optimistic markAllAsRead & partial rollback', () {
    test('marks all read immediately, blocks double tap, and partially rolls back on failure', () async {
      await loadInitial();
      final controller = container.read(noticesControllerProvider.notifier);
      final completer = Completer<void>();
      repository.pendingMarkAllCompleter = completer;
      repository.nextMarkAllError = const NoticeException.server(
        'Batch failed',
      );

      final firstCall = controller.markAllAsRead();
      final duplicateCall = controller.markAllAsRead();

      // Optimistically all read immediately
      var current = container.read(noticesControllerProvider).requireValue;
      expect(current.unreadCount, 0);
      expect(current.hasUnread, isFalse);
      expect(current.isMarkingAllRead, isTrue);

      completer.complete();
      await Future.wait(<Future<void>>[firstCall, duplicateCall]);

      // Double-tap prevented duplicate API request
      expect(repository.markAllAsReadCallCount, 1);

      // Partial rollback: only previously unread (n_001, n_003) restored to unread;
      // previously read (n_002, n_004) remain read!
      current = container.read(noticesControllerProvider).requireValue;
      expect(current.isMarkingAllRead, isFalse);
      expect(current.unreadCount, 2);
      expect(
        current.allNotices.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );
      expect(
        current.allNotices.firstWhere((n) => n.id == 'n_002').isRead,
        isTrue,
      );
      expect(
        current.allNotices.firstWhere((n) => n.id == 'n_003').isRead,
        isFalse,
      );
      expect(
        current.allNotices.firstWhere((n) => n.id == 'n_004').isRead,
        isTrue,
      );
      expect(current.feedbackEvent, isA<MarkAllReadFailedEvent>());

      // Retry succeeds
      await controller.markAllAsRead();
      current = container.read(noticesControllerProvider).requireValue;
      expect(current.unreadCount, 0);
      expect(current.hasUnread, isFalse);
    });
  });

  group('Bonus swipe toggleReadWithUndo & Undo flow', () {
    test('toggles read status optimistically, emits Undo event, and Undo reverts it', () async {
      await loadInitial();
      final controller = container.read(noticesControllerProvider.notifier);

      await controller.toggleReadWithUndo('n_001');
      var current = container.read(noticesControllerProvider).requireValue;
      expect(current.unreadCount, 1);
      expect(current.feedbackEvent, isA<SwipeReadChangedEvent>());

      final swipeEvent = current.feedbackEvent! as SwipeReadChangedEvent;
      expect(swipeEvent.noticeId, 'n_001');
      expect(swipeEvent.markedAsRead, isTrue);

      // Undo reverts back to unread
      await controller.undoReadToggle(
        swipeEvent.noticeId,
        revertToRead: !swipeEvent.markedAsRead,
      );
      current = container.read(noticesControllerProvider).requireValue;
      expect(current.unreadCount, 2);
      expect(
        current.allNotices.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );
      expect(repository.markAsUnreadCallCount, 1);
    });

    test(
      'rolls back swipe-to-unread failure and emits MarkUnreadFailedEvent',
      () async {
        await loadInitial();
        final controller = container.read(noticesControllerProvider.notifier);
        repository.nextMarkUnreadError = const NoticeException.offline();

        await controller.toggleReadWithUndo('n_002');
        final current = container.read(noticesControllerProvider).requireValue;

        // Rolled back to read
        expect(
          current.allNotices.firstWhere((n) => n.id == 'n_002').isRead,
          isTrue,
        );
        expect(current.feedbackEvent, isA<MarkUnreadFailedEvent>());
        final event = current.feedbackEvent! as MarkUnreadFailedEvent;
        expect(event.errorType, NoticeErrorType.offline);
      },
    );
  });

  group('Refresh, DebugFailureController auto-reset & retryLoad', () {
    test('smoothly refreshes without wiping current data and handles debug failure', () async {
      await loadInitial();
      final controller = container.read(noticesControllerProvider.notifier);
      final debugController = container.read(
        debugFailureControllerProvider.notifier,
      );

      // Smooth refresh retains notices while in progress
      final getCompleter = Completer<void>();
      repository.pendingGetCompleter = getCompleter;
      final refreshFuture = controller.refresh();

      var duringRefresh = container
          .read(noticesControllerProvider)
          .requireValue;
      expect(duringRefresh.isRefreshing, isTrue);
      expect(duringRefresh.allNotices, hasLength(4));

      getCompleter.complete();
      await refreshFuture;
      expect(
        container.read(noticesControllerProvider).requireValue.isRefreshing,
        isFalse,
      );

      // Arm Debug Failure Switch -> refresh fails once -> UI switch auto-resets to false
      debugController.setFailNextRequestOnce(true);
      expect(container.read(debugFailureControllerProvider), isTrue);

      await controller.refresh();
      expect(container.read(noticesControllerProvider).hasError, isTrue);
      expect(container.read(debugFailureControllerProvider), isFalse);

      // Retry recovers cleanly
      await controller.retryLoad();
      expect(container.read(noticesControllerProvider).hasValue, isTrue);
      expect(
        container.read(noticesControllerProvider).requireValue.allNotices,
        hasLength(4),
      );
    });
  });
}
