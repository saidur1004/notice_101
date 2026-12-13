import 'package:flutter_riverpod/misc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/notices/data/datasources/notice_local_datasource.dart';
import '../../features/notices/data/datasources/notice_mock_dio_adapter.dart';
import '../../features/notices/data/repositories/notice_repository_impl.dart';
import '../../features/notices/presentation/providers/notice_providers.dart';
import '../network/connectivity_checker.dart';
import '../network/dio_factory.dart';
import '../theme/theme_mode_provider.dart';

/// Composition Root wiring concrete data-layer implementations into Riverpod
/// domain provider overrides so the presentation layer stays 100% decoupled
/// from the data layer.
abstract final class AppDependencies {
  static List<Override> createOverrides(SharedPreferences prefs) {
    final localDataSource = SharedPreferencesNoticeLocalDataSource(prefs);
    final connectivityChecker = const DartIoConnectivityChecker();
    final mockAdapter = NoticeMockDioAdapter(
      localDataSource: localDataSource,
      connectivityChecker: connectivityChecker,
    );
    final dio = DioFactory.create(adapter: mockAdapter);
    final noticeRepository = NoticeRepositoryImpl(
      dio: dio,
      mockAdapter: mockAdapter,
      localDataSource: localDataSource,
    );

    return <Override>[
      sharedPreferencesProvider.overrideWithValue(prefs),
      noticeDebugControlsProvider.overrideWithValue(mockAdapter),
      noticeRepositoryProvider.overrideWithValue(noticeRepository),
    ];
  }
}
