import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/connectivity_checker.dart';
import '../../domain/repositories/notice_debug_controls.dart';
import '../models/notice_dto.dart';
import 'notice_local_datasource.dart';

/// Custom [HttpClientAdapter] for [Dio] simulating the Notice 101 backend API.
///
/// Supported endpoints:
/// - `GET /notices` -> `200 { server_time, notices: [...] }`
/// - `GET /notices?filter=unread` -> `200 { server_time, notices: [...] }`
/// - `POST /notices/{id}/read` -> `200 { id, is_read: true }`
/// - `POST /notices/{id}/unread` -> `200 { id, is_read: false }`
/// - `POST /notices/read-all` -> `200 { updated: <count> }`
///
/// Features:
/// - In-memory state hydrated once from `assets/mock/notices_mock.json` merged
///   with persisted local overrides from [NoticeLocalDataSource].
/// - Deterministic one-shot debug failure flag ([failNextRequestOnce]) with
///   zero random failures.
/// - Real offline detection via [ConnectivityChecker].
class NoticeMockDioAdapter implements HttpClientAdapter, NoticeDebugControls {
  NoticeMockDioAdapter({
    required this._localDataSource,
    required this._connectivityChecker,
    Future<String> Function()? loadMockJson,
    this.initialLoadDelay = AppConstants.initialLoadDelay,
    this.refreshLoadDelay = AppConstants.refreshLoadDelay,
    this.mutationDelay = AppConstants.mutationDelay,
    this.onFailNextRequestOnceChanged,
  }) : _loadMockJson = loadMockJson ?? _defaultAssetLoader;

  static const String isInitialLoadExtraKey = 'isInitialLoad';

  static Future<String> _defaultAssetLoader() {
    return rootBundle.loadString(AppConstants.mockNoticesAssetPath);
  }

  final NoticeLocalDataSource _localDataSource;
  final ConnectivityChecker _connectivityChecker;
  final Future<String> Function() _loadMockJson;

  final Duration initialLoadDelay;
  final Duration refreshLoadDelay;
  final Duration mutationDelay;

  /// Optional listener invoked whenever [failNextRequestOnce] changes
  /// (including when it automatically resets after triggering a failure).
  void Function(bool isArmed)? onFailNextRequestOnceChanged;

  List<Map<String, dynamic>>? _inMemoryNotices;
  bool _failNextRequestOnce = false;

  /// Optional test/debug toggle to force `GET /notices` to return an empty list.
  bool simulateEmptyResponse = false;

  /// Deterministic one-shot debug flag. When set to `true`, the very next
  /// `GET` or `POST` request fails once with HTTP 500 and resets to `false`.
  @override
  bool get failNextRequestOnce => _failNextRequestOnce;

  @override
  set failNextRequestOnce(bool value) {
    if (_failNextRequestOnce == value) return;
    _failNextRequestOnce = value;
    onFailNextRequestOnceChanged?.call(value);
  }

  @override
  void setOnFailNextRequestOnceChanged(void Function(bool isArmed)? listener) {
    onFailNextRequestOnceChanged = listener;
  }

  /// Resets the in-memory dataset so the next request re-hydrates from the
  /// mock JSON asset and current local storage overrides.
  void reset() {
    _inMemoryNotices = null;
  }

  /// Returns a [NoticeDto] snapshot by [id] from in-memory state if hydrated.
  NoticeDto? getInMemoryNoticeById(String id) {
    final items = _inMemoryNotices;
    if (items == null) return null;
    for (final raw in items) {
      if (raw['id'] == id) {
        return NoticeDto.fromJson(Map<String, dynamic>.from(raw));
      }
    }
    return null;
  }

  /// Returns all current in-memory notice IDs (empty if not yet hydrated).
  List<String> get inMemoryNoticeIds {
    final items = _inMemoryNotices;
    if (items == null) return const <String>[];
    return items.map((item) => item['id'] as String).toList(growable: false);
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    final path = options.path;
    final delay = _resolveDelay(method: method, options: options);

    await _delayWithCancellation(delay, cancelFuture);

    // Check real internet connectivity first.
    final isOnline = await _connectivityChecker.hasInternetConnection();
    if (!isOnline) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection detected.',
      );
    }

    // Consume deterministic one-shot debug failure flag if armed.
    if (_failNextRequestOnce) {
      failNextRequestOnce = false;
      return _jsonResponse(
        statusCode: 500,
        body: <String, dynamic>{
          'error': 'simulated_failure',
          'message': 'Deterministic one-shot debug failure triggered.',
        },
      );
    }

    await _ensureHydrated();

    if (method == 'GET' && path == AppConstants.noticesEndpoint) {
      return _handleGetNotices(options);
    }

    if (method == 'POST' && path == AppConstants.markAllReadEndpoint) {
      return _handleMarkAllRead();
    }

    if (method == 'POST') {
      final readMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
      if (readMatch != null) {
        return _handleSetReadStatus(readMatch.group(1)!, isRead: true);
      }

      final unreadMatch = RegExp(r'^/notices/([^/]+)/unread$').firstMatch(path);
      if (unreadMatch != null) {
        return _handleSetReadStatus(unreadMatch.group(1)!, isRead: false);
      }
    }

    return _jsonResponse(
      statusCode: 404,
      body: <String, dynamic>{'error': 'endpoint_not_found', 'path': path},
    );
  }

  Duration _resolveDelay({
    required String method,
    required RequestOptions options,
  }) {
    if (method == 'GET') {
      final isInitial = options.extra[isInitialLoadExtraKey] == true;
      return isInitial ? initialLoadDelay : refreshLoadDelay;
    }
    return mutationDelay;
  }

  Future<void> _delayWithCancellation(
    Duration delay,
    Future<void>? cancelFuture,
  ) async {
    if (delay <= Duration.zero) return;
    if (cancelFuture == null) {
      await Future<void>.delayed(delay);
      return;
    }
    await Future.any<void>(<Future<void>>[
      Future<void>.delayed(delay),
      cancelFuture,
    ]);
  }

  Future<void> _ensureHydrated() async {
    if (_inMemoryNotices != null) return;

    final rawJson = await _loadMockJson();
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final rawNotices =
        (decoded['notices'] as List<dynamic>? ?? const <dynamic>[])
            .cast<Map<String, dynamic>>();

    final overrides = _localDataSource.getReadOverrides();

    _inMemoryNotices = rawNotices.map((item) {
      final copy = Map<String, dynamic>.from(item);
      final id = copy['id'] as String?;
      if (id != null && overrides.containsKey(id)) {
        copy['is_read'] = overrides[id];
      }
      return copy;
    }).toList();
  }

  ResponseBody _handleGetNotices(RequestOptions options) {
    final serverTime = DateTime.now().toUtc().toIso8601String();
    if (simulateEmptyResponse) {
      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{
          'server_time': serverTime,
          'notices': <Map<String, dynamic>>[],
        },
      );
    }

    final filter = options.queryParameters[AppConstants.filterQueryKey]
        ?.toString();
    final unreadOnly = filter == AppConstants.filterUnreadQueryValue;

    final notices = (_inMemoryNotices ?? const <Map<String, dynamic>>[])
        .where((item) => !unreadOnly || item['is_read'] == false)
        .map((item) => Map<String, dynamic>.from(item))
        .toList(growable: false);

    return _jsonResponse(
      statusCode: 200,
      body: <String, dynamic>{'server_time': serverTime, 'notices': notices},
    );
  }

  ResponseBody _handleSetReadStatus(String id, {required bool isRead}) {
    final items = _inMemoryNotices ?? const <Map<String, dynamic>>[];
    final index = items.indexWhere((item) => item['id'] == id);
    if (index == -1) {
      return _jsonResponse(
        statusCode: 404,
        body: <String, dynamic>{'error': 'notice_not_found', 'id': id},
      );
    }

    items[index]['is_read'] = isRead;

    return _jsonResponse(
      statusCode: 200,
      body: <String, dynamic>{'id': id, 'is_read': isRead},
    );
  }

  ResponseBody _handleMarkAllRead() {
    final items = _inMemoryNotices ?? const <Map<String, dynamic>>[];
    var updatedCount = 0;

    for (final item in items) {
      if (item['is_read'] != true) {
        item['is_read'] = true;
        updatedCount++;
      }
    }

    return _jsonResponse(
      statusCode: 200,
      body: <String, dynamic>{'updated': updatedCount},
    );
  }

  ResponseBody _jsonResponse({
    required int statusCode,
    required Map<String, dynamic> body,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {
    // No native sockets held open by the mock adapter.
  }
}
