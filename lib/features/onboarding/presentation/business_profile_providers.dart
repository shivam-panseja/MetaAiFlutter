import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../data/business_profile_repository_impl.dart';
import '../domain/business_profile.dart';
import '../domain/business_profile_repository.dart';

final businessProfileRepositoryProvider =
    Provider<BusinessProfileRepository>((ref) {
  return BusinessProfileRepositoryImpl(ref.watch(apiClientProvider));
});

class BusinessProfileNotifier extends AsyncNotifier<BusinessProfile?> {
  @override
  Future<BusinessProfile?> build() {
    return ref.read(businessProfileRepositoryProvider).fetchBusinessProfile();
  }

  Future<void> save(BusinessProfile profile) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return ref
          .read(businessProfileRepositoryProvider)
          .saveBusinessProfile(profile);
    });
  }
}

final businessProfileProvider =
    AsyncNotifierProvider<BusinessProfileNotifier, BusinessProfile?>(
  BusinessProfileNotifier.new,
);
