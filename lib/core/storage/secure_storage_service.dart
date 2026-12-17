import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Secure client-side storage for non-Instagram session metadata (e.g., user ID,
/// onboarding status cache, FCM token).
///
/// SECURITY: Instagram OAuth access tokens and Canva OAuth tokens are NEVER
/// stored on the client; they are managed exclusively by the backend.
class SecureStorageService {
  SecureStorageService(this._storage);

  final FlutterSecureStorage _storage;

  static const _keySessionHint = 'app_session_user_id';
  static const _keyFcmToken = 'fcm_device_token';
  static const _keyThemeMode = 'app_theme_mode';

  Future<void> saveSessionUserId(String userId) =>
      _storage.write(key: _keySessionHint, value: userId);

  Future<String?> getSessionUserId() => _storage.read(key: _keySessionHint);

  Future<void> saveFcmToken(String token) =>
      _storage.write(key: _keyFcmToken, value: token);

  Future<String?> getFcmToken() => _storage.read(key: _keyFcmToken);

  Future<void> saveThemeMode(String mode) =>
      _storage.write(key: _keyThemeMode, value: mode);

  Future<String?> getThemeMode() => _storage.read(key: _keyThemeMode);

  Future<void> clearSession() async {
    await _storage.delete(key: _keySessionHint);
    await _storage.delete(key: _keyFcmToken);
  }
}

final flutterSecureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService(ref.watch(flutterSecureStorageProvider));
});
