import 'business_profile.dart';

abstract interface class BusinessProfileRepository {
  Future<BusinessProfile?> fetchBusinessProfile();

  Future<BusinessProfile> saveBusinessProfile(BusinessProfile profile);
}
