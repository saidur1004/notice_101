import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/network/connectivity_checker.dart';
import 'package:notice_101/core/network/dio_factory.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_datasource.dart';
import 'package:notice_101/features/notices/data/datasources/notice_mock_dio_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/entities/notice_exception.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeConnectivityChecker implements ConnectivityChecker {
  _FakeConnectivityChecker({this.isOnline = true});

  bool isOnline;

  @override
  Future<bool> hasInternetConnection() async => isOnline;
}

void main() {
  late String mockJsonContent;
  late SharedPreferences prefs;
  late SharedPreferencesNoticeLocalDataSource localDataSource;
  late _FakeConnectivityChecker connectivityChecker;
  late NoticeMockDioAdapter mockAdapter;
  late Dio dio;
  late NoticeRepositoryImpl repository;

  setUpAll(() {
    mockJsonContent = File('assets/mock/notices_mock.json').readAsStringSync();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    prefs = await SharedPreferences.getInstance();
    localDataSource = SharedPreferencesNoticeLocalDataSource(prefs);
    connectivityChecker = _FakeConnectivityChecker(isOnline: true);
    mockAdapter = NoticeMockDioAdapter(
      localDataSource: localDataSource,
      connectivityChecker: connectivityChecker,
      loadMockJson: () async => mockJsonContent,
      initialLoadDelay: Duration.zero,
      refreshLoadDelay: Duration.zero,
      mutationDelay: Duration.zero,
    );
    dio = DioFactory.create(adapter: mockAdapter);
    repository = NoticeRepositoryImpl(
      dio: dio,
      mockAdapter: mockAdapter,
      localDataSource: localDataSource,
    );
  });

  group('Mock Dio Adapter & Repository CRUD endpoints', () {
    test('GET /notices returns 200 with server_time and 12 notices', () async {
      final response = await dio.get<Map<String, dynamic>>('/notices');

      expect(response.statusCode, 200);
      expect(response.data?['server_time'], isA<String>());
      expect(response.data?['notices'], hasLength(12));

      final notices = await repository.getNotices(isInitialLoad: true);
      expect(notices, hasLength(12));
    });

    test('GET /notices?filter=unread returns only unread notices', () async {
      final unread = await repository.getNotices(unreadOnly: true);

      expect(unread, isNotEmpty);
      expect(unread.every((n) => !n.isRead), isTrue);
      expect(unread.length, 6);
    });

    test(
      'POST /notices/{id}/read updates in-memory state and local storage',
      () async {
        final initial = await repository.getNotices();
        expect(initial.firstWhere((n) => n.id == 'n_001').isRead, isFalse);

        final updated = await repository.markAsRead('n_001');
        expect(updated.id, 'n_001');
        expect(updated.isRead, isTrue);

        // Next GET reflects updated in-memory read state
        final reloaded = await repository.getNotices();
        expect(reloaded.firstWhere((n) => n.id == 'n_001').isRead, isTrue);

        // Local storage persisted the read override
        expect(localDataSource.getReadOverrides()['n_001'], isTrue);
      },
    );

    test(
      'POST /notices/{id}/unread marks read notice back to unread',
      () async {
        final initial = await repository.getNotices();
        expect(initial.firstWhere((n) => n.id == 'n_002').isRead, isTrue);

        final updated = await repository.markAsUnread('n_002');
        expect(updated.isRead, isFalse);

        final reloaded = await repository.getNotices();
        expect(reloaded.firstWhere((n) => n.id == 'n_002').isRead, isFalse);
        expect(localDataSource.getReadOverrides()['n_002'], isFalse);
      },
    );

    test(
      'POST /notices/read-all marks all unread notices read and returns count',
      () async {
        final updatedCount = await repository.markAllAsRead();
        expect(updatedCount, 6);

        final unreadAfter = await repository.getNotices(unreadOnly: true);
        expect(unreadAfter, isEmpty);

        // Calling read-all again updates 0 items
        final secondCount = await repository.markAllAsRead();
        expect(secondCount, 0);
      },
    );

    test('POST unknown notice id throws NoticeException.notFound', () async {
      await expectLater(
        repository.markAsRead('n_999'),
        throwsA(
          isA<NoticeException>().having(
            (e) => e.type,
            'type',
            NoticeErrorType.notFound,
          ),
        ),
      );
    });
  });

  group('Deterministic one-shot failure & rollback integrity', () {
    test(
      'failNextRequestOnce fails one GET, auto-resets, and retry succeeds',
      () async {
        final flagEvents = <bool>[];
        mockAdapter.onFailNextRequestOnceChanged = flagEvents.add;

        mockAdapter.failNextRequestOnce = true;
        expect(mockAdapter.failNextRequestOnce, isTrue);

        await expectLater(
          repository.getNotices(),
          throwsA(
            isA<NoticeException>().having(
              (e) => e.type,
              'type',
              NoticeErrorType.server,
            ),
          ),
        );

        // Auto-reset after single failure
        expect(mockAdapter.failNextRequestOnce, isFalse);
        expect(flagEvents, equals(<bool>[true, false]));

        // Immediate retry succeeds cleanly
        final notices = await repository.getNotices();
        expect(notices, hasLength(12));
      },
    );

    test('failNextRequestOnce on POST leaves in-memory and local state unchanged for rollback', () async {
      await repository.getNotices();
      mockAdapter.failNextRequestOnce = true;

      await expectLater(
        repository.markAsRead('n_001'),
        throwsA(
          isA<NoticeException>().having(
            (e) => e.type,
            'type',
            NoticeErrorType.server,
          ),
        ),
      );

      // Flag consumed & reset; neither in-memory nor SharedPreferences changed
      expect(mockAdapter.failNextRequestOnce, isFalse);
      expect(localDataSource.getReadOverrides().containsKey('n_001'), isFalse);

      final afterFail = await repository.getNotices();
      expect(afterFail.firstWhere((n) => n.id == 'n_001').isRead, isFalse);

      // Retry succeeds cleanly
      final retried = await repository.markAsRead('n_001');
      expect(retried.isRead, isTrue);
    });
  });

  group('Real offline detection & recovery', () {
    test('throws NoticeException.offline when disconnected and recovers when online', () async {
      connectivityChecker.isOnline = false;

      await expectLater(
        repository.getNotices(),
        throwsA(
          isA<NoticeException>()
              .having((e) => e.type, 'type', NoticeErrorType.offline)
              .having((e) => e.isOffline, 'isOffline', isTrue),
        ),
      );

      await expectLater(
        repository.markAsRead('n_001'),
        throwsA(
          isA<NoticeException>().having(
            (e) => e.type,
            'type',
            NoticeErrorType.offline,
          ),
        ),
      );

      expect(localDataSource.getReadOverrides(), isEmpty);

      // Reconnect and verify Retry works
      connectivityChecker.isOnline = true;
      final notices = await repository.getNotices();
      expect(notices, hasLength(12));
    });
  });

  group('Local storage persistence across simulated app restart', () {
    test('preserves both read and unread overrides after fresh adapter/repo restart', () async {
      // Mark n_001 (default unread) -> read, and n_002 (default read) -> unread
      await repository.markAsRead('n_001');
      await repository.markAsUnread('n_002');

      // Simulate full app restart with brand-new adapter, Dio, and repository
      // sharing only the persisted SharedPreferences instance.
      final restartedLocal = SharedPreferencesNoticeLocalDataSource(prefs);
      final restartedAdapter = NoticeMockDioAdapter(
        localDataSource: restartedLocal,
        connectivityChecker: _FakeConnectivityChecker(isOnline: true),
        loadMockJson: () async => mockJsonContent,
        initialLoadDelay: Duration.zero,
        refreshLoadDelay: Duration.zero,
        mutationDelay: Duration.zero,
      );
      final restartedRepo = NoticeRepositoryImpl(
        dio: DioFactory.create(adapter: restartedAdapter),
        mockAdapter: restartedAdapter,
        localDataSource: restartedLocal,
      );

      final notices = await restartedRepo.getNotices();
      expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
      expect(notices.firstWhere((n) => n.id == 'n_002').isRead, isFalse);

      // Reset clears local overrides and restores initial JSON defaults
      await restartedRepo.resetMockData();
      final resetNotices = await restartedRepo.getNotices();
      expect(resetNotices.firstWhere((n) => n.id == 'n_001').isRead, isFalse);
      expect(resetNotices.firstWhere((n) => n.id == 'n_002').isRead, isTrue);
    });
  });
}
