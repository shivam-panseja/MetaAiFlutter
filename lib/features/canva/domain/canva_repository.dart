import '../../instagram/domain/instagram_account.dart';
import 'canva_models.dart';

/// Modular Canva API integration mediated by the backend.
///
/// Never exposes Canva client secrets or access tokens in Flutter.
abstract interface class CanvaRepository {
  Future<CanvaConnectionStatus> fetchStatus();

  Future<OAuthInitiationResult> initiateOAuth({required String redirectUri});

  Future<void> disconnect();

  Future<List<CanvaDesign>> fetchDesigns();

  Future<CanvaDesign> createDesign({
    required String title,
    required String assetType,
  });

  Future<void> attachDesignToContent({
    required String contentId,
    required String designId,
  });
}
