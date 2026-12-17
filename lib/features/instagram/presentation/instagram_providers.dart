import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/config/app_config.dart';
import '../data/instagram_repository_impl.dart';
import '../domain/instagram_account.dart';
import '../domain/instagram_repository.dart';

final instagramRepositoryProvider = Provider<InstagramRepository>((ref) {
  return InstagramRepositoryImpl(ref.watch(apiClientProvider));
});

class InstagramAccountsNotifier
    extends AsyncNotifier<List<InstagramAccount>> {
  @override
  Future<List<InstagramAccount>> build() {
    return ref.read(instagramRepositoryProvider).fetchConnectedAccounts();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return ref.read(instagramRepositoryProvider).fetchConnectedAccounts();
    });
  }

  Future<OAuthInitiationResult> initiateOAuth() {
    final scheme = ref.read(appConfigProvider).oauthCallbackScheme;
    return ref.read(instagramRepositoryProvider).initiateMetaOAuth(
          redirectUri: '$scheme://oauth/instagram',
        );
  }

  Future<OAuthInitiationResult> reconnect(String accountId) {
    return ref.read(instagramRepositoryProvider).reconnectAccount(accountId);
  }

  Future<void> disconnect(String accountId) async {
    await ref.read(instagramRepositoryProvider).disconnectAccount(accountId);
    await refresh();
  }
}

final instagramAccountsProvider = AsyncNotifierProvider<
    InstagramAccountsNotifier, List<InstagramAccount>>(
  InstagramAccountsNotifier.new,
);
