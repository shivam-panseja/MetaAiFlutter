import 'package:dio/dio.dart';

/// Base application exception used across repositories and UI layers.
sealed class AppException implements Exception {
  const AppException(this.message, {this.code, this.statusCode});

  final String message;
  final String? code;
  final int? statusCode;

  @override
  String toString() => 'AppException(code: $code, statusCode: $statusCode, message: $message)';
}

final class NetworkException extends AppException {
  const NetworkException([
    super.message = 'Unable to reach the server. Check your connection and try again.',
  ]) : super(code: 'NETWORK_ERROR');
}

final class TimeoutException extends AppException {
  const TimeoutException([
    super.message = 'The request timed out. Please try again.',
  ]) : super(code: 'TIMEOUT');
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException([
    super.message = 'Your session has expired. Please sign in again.',
  ]) : super(code: 'UNAUTHORIZED', statusCode: 401);
}

final class ForbiddenException extends AppException {
  const ForbiddenException([
    super.message = 'You do not have permission to perform this action.',
  ]) : super(code: 'FORBIDDEN', statusCode: 403);
}

final class NotFoundException extends AppException {
  const NotFoundException([
    super.message = 'The requested resource was not found on the server.',
  ]) : super(code: 'NOT_FOUND', statusCode: 404);
}

final class ValidationException extends AppException {
  const ValidationException(
    super.message, {
    this.fieldErrors = const {},
  }) : super(code: 'VALIDATION_ERROR', statusCode: 422);

  final Map<String, String> fieldErrors;
}

final class BackendUnavailableException extends AppException {
  const BackendUnavailableException([
    super.message = 'Backend API endpoint is unavailable or not yet deployed.',
    int? statusCode,
  ]) : super(code: 'BACKEND_UNAVAILABLE', statusCode: statusCode);
}

final class AuthNotConfiguredException extends AppException {
  const AuthNotConfiguredException([
    super.message =
        'Firebase Authentication is not configured yet. Run `flutterfire configure` to enable email login.',
  ]) : super(code: 'AUTH_NOT_CONFIGURED');
}

final class UnknownAppException extends AppException {
  const UnknownAppException([
    super.message = 'An unexpected error occurred. Please try again.',
  ]) : super(code: 'UNKNOWN');
}

/// Maps [DioException] into a typed [AppException].
AppException mapDioException(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const TimeoutException();
    case DioExceptionType.connectionError:
      return const NetworkException(
        'Cannot connect to the backend API. Verify API_BASE_URL and server status.',
      );
    case DioExceptionType.cancel:
      return const UnknownAppException('Request was cancelled.');
    case DioExceptionType.badCertificate:
      return const NetworkException('SSL certificate verification failed.');
    case DioExceptionType.badResponse:
      final statusCode = error.response?.statusCode;
      final data = error.response?.data;
      final serverMessage = _extractMessage(data);

      if (statusCode == 401) {
        return UnauthorizedException(
          serverMessage ?? 'Authentication required. Please log in again.',
        );
      }
      if (statusCode == 403) {
        return ForbiddenException(
          serverMessage ?? 'Access denied for this resource.',
        );
      }
      if (statusCode == 404) {
        return NotFoundException(
          serverMessage ?? 'Endpoint or resource not found (404).',
        );
      }
      if (statusCode == 400 || statusCode == 422) {
        return ValidationException(
          serverMessage ?? 'Invalid input submitted.',
          fieldErrors: _extractFieldErrors(data),
        );
      }
      if (statusCode != null && statusCode >= 500) {
        return BackendUnavailableException(
          serverMessage ?? 'Server error ($statusCode). Please try again later.',
          statusCode,
        );
      }
      return UnknownAppException(
        serverMessage ?? 'Request failed with status $statusCode.',
      );
    case DioExceptionType.unknown:
      return const NetworkException();
  }
}

String? _extractMessage(dynamic data) {
  if (data is Map<String, dynamic>) {
    final msg = data['message'];
    if (msg is String && msg.isNotEmpty) return msg;
    if (msg is List && msg.isNotEmpty) return msg.first.toString();
  }
  return null;
}

Map<String, String> _extractFieldErrors(dynamic data) {
  if (data is Map<String, dynamic> && data['errors'] is Map) {
    final raw = data['errors'] as Map;
    return raw.map((k, v) => MapEntry(k.toString(), v.toString()));
  }
  return const {};
}
