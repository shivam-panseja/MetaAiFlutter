import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/config/app_config.dart';
import '../../instagram/domain/instagram_account.dart';
import '../data/canva_repository_impl.dart';
import '../domain/canva_models.dart';
import '../domain/canva_repository.dart';

final canvaRepositoryProvider = Provider<CanvaRepository>((ref) {
  return CanvaRepositoryImpl(ref.watch(apiClientProvider));
});

final canvaStatusProvider = FutureProvider<CanvaConnectionStatus>((ref) {
  return ref.read(canvaRepositoryProvider).fetchStatus();
});

final canvaDesignsProvider = FutureProvider<List<CanvaDesign>>((ref) {
  return ref.read(canvaRepositoryProvider).fetchDesigns();
});

class CanvaActionsNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<OAuthInitiationResult> initiateOAuth() {
    final scheme = ref.read(appConfigProvider).oauthCallbackScheme;
    return ref.read(canvaRepositoryProvider).initiateOAuth(
          redirectUri: '$scheme://oauth/canva',
        );
  }

  Future<void> disconnect() async {
    await ref.read(canvaRepositoryProvider).disconnect();
    ref.invalidate(canvaStatusProvider);
  }

  Future<CanvaDesign> createDesign({
    required String title,
    required String assetType,
  }) async {
    final design = await ref
        .read(canvaRepositoryProvider)
        .createDesign(title: title, assetType: assetType);
    ref.invalidate(canvaDesignsProvider);
    return design;
  }

  Future<void> attachToContent({
    required String contentId,
    required String designId,
  }) {
    return ref.read(canvaRepositoryProvider).attachDesignToContent(
          contentId: contentId,
          designId: designId,
        );
  }
}

final canvaActionsProvider = AsyncNotifierProvider<CanvaActionsNotifier, void>(
  CanvaActionsNotifier.new,
);
