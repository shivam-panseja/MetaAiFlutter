import '../../../core/api/api_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../domain/instagram_account.dart';
import '../domain/instagram_repository.dart';

class InstagramRepositoryImpl implements InstagramRepository {
  InstagramRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<OAuthInitiationResult> initiateMetaOAuth({
    required String redirectUri,
  }) {
    return _apiClient.get<OAuthInitiationResult>(
      ApiEndpoints.instagramConnect,
      queryParameters: {'redirectUri': redirectUri},
      parser: (data) =>
          OAuthInitiationResult.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<List<InstagramAccount>> fetchConnectedAccounts() {
    return _apiClient.get<List<InstagramAccount>>(
      ApiEndpoints.instagramAccounts,
      parser: (data) {
        final list = data is List
            ? data
            : (data is Map<String, dynamic> && data['items'] is List)
                ? data['items'] as List
                : const <dynamic>[];
        return list
            .map((e) => InstagramAccount.fromJson(e as Map<String, dynamic>))
            .toList();
      },
    );
  }

  @override
  Future<OAuthInitiationResult> reconnectAccount(String accountId) {
    return initiateMetaOAuth(redirectUri: 'mymetaai://oauth/instagram');
  }

  @override
  Future<void> disconnectAccount(String accountId) {
    return _apiClient.delete<void>(
      ApiEndpoints.instagramAccountById(accountId),
    );
  }
}
