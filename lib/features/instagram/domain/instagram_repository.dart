import 'instagram_account.dart';

/// Backend-mediated Meta OAuth & Instagram account management.
///
/// Flutter NEVER asks for Instagram passwords or stores Instagram access tokens.
abstract interface class InstagramRepository {
  Future<OAuthInitiationResult> initiateMetaOAuth({required String redirectUri});

  Future<List<InstagramAccount>> fetchConnectedAccounts();

  Future<OAuthInitiationResult> reconnectAccount(String accountId);

  Future<void> disconnectAccount(String accountId);
}
