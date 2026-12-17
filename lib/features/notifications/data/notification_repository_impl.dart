import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../../../core/api/api_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../domain/notification_models.dart';
import '../domain/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl(this._apiClient, this._secureStorage);

  final ApiClient _apiClient;
  final SecureStorageService _secureStorage;

  @override
  Future<List<AppNotification>> fetchNotifications() {
    return _apiClient.get<List<AppNotification>>(
      ApiEndpoints.notifications,
      parser: (data) => (data as List<dynamic>)
          .map((e) => AppNotification.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  Future<void> markAsRead(String notificationId) {
    return _apiClient.post<void>(
      ApiEndpoints.notificationMarkRead(notificationId),
    );
  }

  @override
  Future<NotificationPreferences> fetchPreferences() {
    return _apiClient.get<NotificationPreferences>(
      ApiEndpoints.notificationPreferences,
      parser: (data) =>
          NotificationPreferences.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<NotificationPreferences> updatePreferences(
    NotificationPreferences prefs,
  ) {
    return _apiClient.put<NotificationPreferences>(
      ApiEndpoints.notificationPreferences,
      data: prefs.toJson(),
      parser: (data) =>
          NotificationPreferences.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<void> registerFcmToken(String token) async {
    await _secureStorage.saveFcmToken(token);
    await _apiClient.post<void>(
      ApiEndpoints.fcmToken,
      data: {'token': token},
    );
  }

  /// Requests permission and registers FCM token when Firebase is configured.
  Future<void> initializePushMessaging() async {
    if (Firebase.apps.isEmpty) return;
    final messaging = FirebaseMessaging.instance;
    await messaging.requestPermission();
    messaging.onRegistered.listen(registerFcmToken);
  }
}
