import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../errors/app_exception.dart';

/// Callback that retrieves the current Firebase ID token (force-refreshed when requested).
typedef TokenProvider = Future<String?> Function({bool forceRefresh});

/// Callback that retrieves the active workspace ID for the `x-workspace-id` header.
typedef WorkspaceIdProvider = String? Function();

/// Centralized REST API client backed by [Dio].
///
/// Handles:
/// - Base URL (`http://localhost:3000/api/v1` in dev) & timeouts from [AppConfig]
/// - Auth token (`Authorization: Bearer <token>`) & `x-workspace-id` header injection
/// - 401 token refresh retry
/// - Standardized [AppException] mapping
/// - Redacted request/response logging
class ApiClient {
  ApiClient({
    required AppConfig config,
    required TokenProvider tokenProvider,
    WorkspaceIdProvider? workspaceIdProvider,
    VoidCallback? onUnauthorized,
    Dio? dio,
  }) : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: config.apiBaseUrl,
                connectTimeout: config.connectTimeout,
                receiveTimeout: config.receiveTimeout,
                headers: const {
                  'Content-Type': 'application/json',
                  'Accept': 'application/json',
                },
              ),
            ) {
    _dio.interceptors.addAll([
      _AuthInterceptor(
        dio: _dio,
        tokenProvider: tokenProvider,
        workspaceIdProvider: workspaceIdProvider,
        onUnauthorized: onUnauthorized,
      ),
      if (config.isDevelopment) _SafeLoggingInterceptor(),
    ]);
  }

  final Dio _dio;

  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic data)? parser,
  }) async {
    try {
      final response = await _dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
      );
      return _parse(response.data, parser);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  Future<T> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic data)? parser,
  }) async {
    try {
      final response = await _dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _parse(response.data, parser);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  Future<T> put<T>(
    String path, {
    Object? data,
    T Function(dynamic data)? parser,
  }) async {
    try {
      final response = await _dio.put<dynamic>(path, data: data);
      return _parse(response.data, parser);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  Future<T> patch<T>(
    String path, {
    Object? data,
    T Function(dynamic data)? parser,
  }) async {
    try {
      final response = await _dio.patch<dynamic>(path, data: data);
      return _parse(response.data, parser);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  Future<T> delete<T>(
    String path, {
    Object? data,
    T Function(dynamic data)? parser,
  }) async {
    try {
      final response = await _dio.delete<dynamic>(path, data: data);
      return _parse(response.data, parser);
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }

  T _parse<T>(dynamic raw, T Function(dynamic data)? parser) {
    final unwrapped = _unwrapEnvelope(raw);
    if (parser != null) {
      return parser(unwrapped);
    }
    return unwrapped as T;
  }

  /// Unwraps NestJS `{ success, data, requestId }` envelopes and paginated `{ items, ... }` if needed.
  dynamic _unwrapEnvelope(dynamic raw) {
    if (raw is Map<String, dynamic> && raw.containsKey('data')) {
      return raw['data'];
    }
    return raw;
  }
}

class _AuthInterceptor extends Interceptor {
  _AuthInterceptor({
    required this.dio,
    required this.tokenProvider,
    this.workspaceIdProvider,
    this.onUnauthorized,
  });

  final Dio dio;
  final TokenProvider tokenProvider;
  final WorkspaceIdProvider? workspaceIdProvider;
  final VoidCallback? onUnauthorized;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await tokenProvider(forceRefresh: false);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    final workspaceId = workspaceIdProvider?.call();
    if (workspaceId != null && workspaceId.isNotEmpty) {
      options.headers['x-workspace-id'] = workspaceId;
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final isUnauthorized = err.response?.statusCode == 401;
    final alreadyRetried = err.requestOptions.extra['_retried'] == true;

    if (isUnauthorized && !alreadyRetried) {
      final refreshed = await tokenProvider(forceRefresh: true);
      if (refreshed != null && refreshed.isNotEmpty) {
        final retryOptions = err.requestOptions;
        retryOptions.extra['_retried'] = true;
        retryOptions.headers['Authorization'] = 'Bearer $refreshed';
        try {
          final response = await dio.fetch<dynamic>(retryOptions);
          handler.resolve(response);
          return;
        } on DioException catch (retryErr) {
          handler.next(retryErr);
          return;
        }
      }
      onUnauthorized?.call();
    }
    handler.next(err);
  }
}

class _SafeLoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    debugPrint('[API] --> ${options.method} ${options.path}');
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    debugPrint('[API] <-- ${response.statusCode} ${response.requestOptions.path}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    debugPrint(
      '[API] <-- ERROR ${err.response?.statusCode ?? 'NET'} ${err.requestOptions.path}',
    );
    handler.next(err);
  }
}

/// Overridden in `main.dart` to supply the Firebase ID token.
final tokenProviderCallbackProvider = Provider<TokenProvider>((ref) {
  return ({bool forceRefresh = false}) async => null;
});

/// Overridden in `main.dart` or updated by `WorkspaceNotifier` to supply `x-workspace-id`.
class ActiveWorkspaceIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void setWorkspaceId(String? id) => state = id;
}

final activeWorkspaceIdProvider =
    NotifierProvider<ActiveWorkspaceIdNotifier, String?>(
  ActiveWorkspaceIdNotifier.new,
);

final apiClientProvider = Provider<ApiClient>((ref) {
  final config = ref.watch(appConfigProvider);
  final tokenProvider = ref.watch(tokenProviderCallbackProvider);
  return ApiClient(
    config: config,
    tokenProvider: tokenProvider,
    workspaceIdProvider: () => ref.read(activeWorkspaceIdProvider),
  );
});
