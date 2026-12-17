import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../data/notification_repository_impl.dart';
import '../domain/notification_models.dart';
import '../domain/notification_repository.dart';

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepositoryImpl(
    ref.watch(apiClientProvider),
    ref.watch(secureStorageServiceProvider),
  );
});

class NotificationsNotifier extends AsyncNotifier<List<AppNotification>> {
  @override
  Future<List<AppNotification>> build() {
    return ref.read(notificationRepositoryProvider).fetchNotifications();
  }

  Future<void> markRead(String id) async {
    await ref.read(notificationRepositoryProvider).markAsRead(id);
    ref.invalidateSelf();
  }
}

final notificationsProvider =
    AsyncNotifierProvider<NotificationsNotifier, List<AppNotification>>(
  NotificationsNotifier.new,
);

class NotificationPreferencesNotifier
    extends AsyncNotifier<NotificationPreferences> {
  @override
  Future<NotificationPreferences> build() {
    return ref.read(notificationRepositoryProvider).fetchPreferences();
  }

  Future<void> updatePrefs(NotificationPreferences prefs) async {
    state = AsyncData(prefs);
    state = await AsyncValue.guard(() async {
      return ref
          .read(notificationRepositoryProvider)
          .updatePreferences(prefs);
    });
  }
}

final notificationPreferencesProvider = AsyncNotifierProvider<
    NotificationPreferencesNotifier, NotificationPreferences>(
  NotificationPreferencesNotifier.new,
);
