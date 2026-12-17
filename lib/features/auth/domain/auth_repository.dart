import 'app_user.dart';

/// Contract for application authentication (Firebase Auth + backend session sync).
abstract interface class AuthRepository {
  Stream<AppUser?> authStateChanges();

  AppUser? get currentUser;

  bool get isConfigured;

  Future<String?> getIdToken({bool forceRefresh = false});

  Future<AppUser> signInWithEmail({
    required String email,
    required String password,
  });

  Future<AppUser> signUpWithEmail({
    required String email,
    required String password,
    String? displayName,
  });

  Future<void> sendPasswordResetEmail(String email);

  Future<void> signOut();

  Future<void> deleteAccount();
}
