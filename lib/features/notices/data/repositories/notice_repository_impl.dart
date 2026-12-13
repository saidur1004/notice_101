import 'package:dio/dio.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_exception.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/notice_local_datasource.dart';
import '../datasources/notice_mock_dio_adapter.dart';
import '../models/notice_dto.dart';

/// Concrete [NoticeRepository] coordinating [Dio] (backed by
/// [NoticeMockDioAdapter]) and [NoticeLocalDataSource] (`SharedPreferences`).
///
/// Local storage is updated **only after** a mock API mutation succeeds so
/// failed saves roll back cleanly without leaving stale local flags behind.
class NoticeRepositoryImpl implements NoticeRepository {
  const NoticeRepositoryImpl({
    required this._dio,
    required this._mockAdapter,
    required this._localDataSource,
  });

  final Dio _dio;
  final NoticeMockDioAdapter _mockAdapter;
  final NoticeLocalDataSource _localDataSource;

  @override
  Future<List<Notice>> getNotices({
    bool unreadOnly = false,
    bool isInitialLoad = false,
  }) async {
    return _guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        AppConstants.noticesEndpoint,
        queryParameters: unreadOnly
            ? <String, dynamic>{
                AppConstants.filterQueryKey:
                    AppConstants.filterUnreadQueryValue,
              }
            : null,
        options: Options(
          extra: <String, dynamic>{
            NoticeMockDioAdapter.isInitialLoadExtraKey: isInitialLoad,
          },
        ),
      );

      final data = response.data;
      if (data == null) {
        throw const NoticeException.server('Empty response payload.');
      }

      final parsed = NoticesResponseDto.fromJson(data);
      final serverNow = DateTime.tryParse(parsed.serverTime)?.toLocal();

      return parsed.notices
          .map((dto) => dto.toDomain(referenceNow: serverNow))
          .toList(growable: false);
    });
  }

  @override
  Future<Notice> markAsRead(String id) {
    return _setNoticeReadStatus(
      id: id,
      endpoint: AppConstants.markNoticeReadEndpoint(id),
      isRead: true,
    );
  }

  @override
  Future<Notice> markAsUnread(String id) {
    return _setNoticeReadStatus(
      id: id,
      endpoint: AppConstants.markNoticeUnreadEndpoint(id),
      isRead: false,
    );
  }

  @override
  Future<int> markAllAsRead() async {
    return _guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        AppConstants.markAllReadEndpoint,
      );

      final data = response.data;
      final updated = (data?['updated'] as num?)?.toInt() ?? 0;

      // Persist all known notice IDs as read only after API confirms HTTP 200.
      await _localDataSource.setAllRead(_mockAdapter.inMemoryNoticeIds);

      return updated;
    });
  }

  @override
  Future<void> resetMockData() async {
    await _localDataSource.clearOverrides();
    _mockAdapter.reset();
  }

  Future<Notice> _setNoticeReadStatus({
    required String id,
    required String endpoint,
    required bool isRead,
  }) async {
    return _guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(endpoint);
      final data = response.data;
      if (data == null || data['is_read'] != isRead) {
        throw const NoticeException.server('Unexpected mutation response.');
      }

      // Persist locally strictly after mock API succeeds.
      await _localDataSource.setReadStatus(id, isRead: isRead);

      final updatedDto = _mockAdapter.getInMemoryNoticeById(id);
      if (updatedDto == null) {
        throw NoticeException.notFound('Notice $id not found after update.');
      }

      return updatedDto.toDomain();
    });
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on NoticeException {
      rethrow;
    } on DioException catch (error) {
      throw _mapDioException(error);
    } catch (error) {
      throw NoticeException.unknown(error.toString());
    }
  }

  NoticeException _mapDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NoticeException.offline(error.message);
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        if (statusCode == 404) {
          return NoticeException.notFound(error.message);
        }
        return NoticeException.server(
          'HTTP ${statusCode ?? 'unknown'}: ${error.message}',
        );
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.unknown:
        return NoticeException.unknown(error.message);
    }
  }
}
