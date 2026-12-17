import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import '../../../core/api/api_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../domain/app_user.dart';
import '../domain/auth_repository.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({
    required ApiClient apiClient,
    required SecureStorageService secureStorage,
    FirebaseAuth? firebaseAuth,
    // ignore: prefer_initializing_formals
  })  : _apiClient = apiClient,
        // ignore: prefer_initializing_formals
        _secureStorage = secureStorage,
        _injectedAuth = firebaseAuth;

  final ApiClient _apiClient;
  final SecureStorageService _secureStorage;
  final FirebaseAuth? _injectedAuth;

  @override
  bool get isConfigured => _injectedAuth != null || Firebase.apps.isNotEmpty;

  FirebaseAuth get _auth {
    if (_injectedAuth != null) return _injectedAuth;
    if (Firebase.apps.isEmpty) {
      throw const AuthNotConfiguredException();
    }
    return FirebaseAuth.instance;
  }

  @override
  Stream<AppUser?> authStateChanges() {
    if (!isConfigured) {
      return Stream.value(null);
    }
    return _auth.authStateChanges().map(_mapUser);
  }

  @override
  AppUser? get currentUser {
    if (!isConfigured) return null;
    return _mapUser(_auth.currentUser);
  }

  @override
  Future<String?> getIdToken({bool forceRefresh = false}) async {
    if (!isConfigured) return null;
    return _auth.currentUser?.getIdToken(forceRefresh);
  }

  @override
  Future<AppUser> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = _mapUser(credential.user);
      if (user == null) {
        throw const UnknownAppException('Failed to sign in.');
      }
      await _secureStorage.saveSessionUserId(user.uid);
      await _syncBackendSession();
      return user;
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseError(e);
    }
  }

  @override
  Future<AppUser> signUpWithEmail({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      if (displayName != null && displayName.trim().isNotEmpty) {
        await credential.user?.updateDisplayName(displayName.trim());
      }
      final user = _mapUser(_auth.currentUser ?? credential.user);
      if (user == null) {
        throw const UnknownAppException('Failed to create account.');
      }
      await _secureStorage.saveSessionUserId(user.uid);
      await _syncBackendSession();
      return user;
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseError(e);
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseError(e);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _apiClient.post<dynamic>(ApiEndpoints.authLogout);
    } on AppException {
      // Ignore backend logout errors when clearing local session.
    }
    if (isConfigured) {
      await _auth.signOut();
    }
    await _secureStorage.clearSession();
  }

  @override
  Future<void> deleteAccount() async {
    try {
      await _apiClient.delete<dynamic>(ApiEndpoints.deleteAccount);
    } catch (_) {
      // Backend deletion attempted; proceed to delete Firebase user if present.
    }
    if (isConfigured && _auth.currentUser != null) {
      try {
        await _auth.currentUser!.delete();
      } on FirebaseAuthException catch (e) {
        throw _mapFirebaseError(e);
      }
    }
    await _secureStorage.clearSession();
  }

  Future<void> _syncBackendSession() async {
    try {
      await _apiClient.post<dynamic>(ApiEndpoints.authVerify);
    } on AppException {
      // Allow Firebase login to succeed even if backend verification
      // is unavailable; downstream screens will surface backend status.
    }
  }

  AppUser? _mapUser(User? user) {
    if (user == null) return null;
    return AppUser(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
      emailVerified: user.emailVerified,
    );
  }

  AppException _mapFirebaseError(FirebaseAuthException e) {
    return switch (e.code) {
      'user-not-found' || 'wrong-password' || 'invalid-credential' =>
        const ValidationException('Invalid email or password.'),
      'email-already-in-use' =>
        const ValidationException('An account with this email already exists.'),
      'weak-password' =>
        const ValidationException('Password must be at least 6 characters.'),
      'invalid-email' =>
        const ValidationException('Please enter a valid email address.'),
      'requires-recent-login' => const UnauthorizedException(
          'Please sign in again before deleting your account.',
        ),
      'network-request-failed' => const NetworkException(),
      _ => UnknownAppException(e.message ?? 'Authentication failed.'),
    };
  }
}
