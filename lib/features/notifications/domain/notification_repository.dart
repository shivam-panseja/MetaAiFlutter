import 'notification_models.dart';

abstract interface class NotificationRepository {
  Future<List<AppNotification>> fetchNotifications();

  Future<void> markAsRead(String notificationId);

  Future<NotificationPreferences> fetchPreferences();

  Future<NotificationPreferences> updatePreferences(
    NotificationPreferences prefs,
  );

  Future<void> registerFcmToken(String token);
}
