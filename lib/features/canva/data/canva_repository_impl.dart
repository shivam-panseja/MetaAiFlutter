import '../../../core/api/api_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../../instagram/domain/instagram_account.dart';
import '../domain/canva_models.dart';
import '../domain/canva_repository.dart';

class CanvaRepositoryImpl implements CanvaRepository {
  CanvaRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<CanvaConnectionStatus> fetchStatus() {
    return _apiClient.get<CanvaConnectionStatus>(
      ApiEndpoints.canvaStatus,
      parser: (data) =>
          CanvaConnectionStatus.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<OAuthInitiationResult> initiateOAuth({required String redirectUri}) {
    return _apiClient.post<OAuthInitiationResult>(
      ApiEndpoints.canvaOAuthInitiate,
      data: {'redirectUri': redirectUri},
      parser: (data) =>
          OAuthInitiationResult.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<void> disconnect() {
    return _apiClient.post<void>(ApiEndpoints.canvaDisconnect);
  }

  @override
  Future<List<CanvaDesign>> fetchDesigns() {
    return _apiClient.get<List<CanvaDesign>>(
      ApiEndpoints.canvaDesigns,
      parser: (data) => (data as List<dynamic>)
          .map((e) => CanvaDesign.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  Future<CanvaDesign> createDesign({
    required String title,
    required String assetType,
  }) {
    return _apiClient.post<CanvaDesign>(
      ApiEndpoints.canvaDesigns,
      data: {'title': title, 'assetType': assetType},
      parser: (data) => CanvaDesign.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<void> attachDesignToContent({
    required String contentId,
    required String designId,
  }) {
    return _apiClient.post<void>(
      ApiEndpoints.canvaAttachDesign(contentId),
      data: {'designId': designId},
    );
  }
}
