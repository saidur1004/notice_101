import 'package:dio/dio.dart';

import '../constants/app_constants.dart';

/// Factory for creating a consistently configured [Dio] client.
abstract final class DioFactory {
  static Dio create({HttpClientAdapter? adapter}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        contentType: Headers.jsonContentType,
        responseType: ResponseType.json,
      ),
    );
    if (adapter != null) {
      dio.httpClientAdapter = adapter;
    }
    return dio;
  }
}
