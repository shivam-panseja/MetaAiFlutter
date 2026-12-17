import '../../../core/api/api_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../../../core/errors/app_exception.dart';
import '../domain/business_profile.dart';
import '../domain/business_profile_repository.dart';

class BusinessProfileRepositoryImpl implements BusinessProfileRepository {
  BusinessProfileRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<BusinessProfile?> fetchBusinessProfile() async {
    try {
      final raw = await _apiClient.get<dynamic>(ApiEndpoints.businessProfiles);
      final items = _extractList(raw);
      if (items.isEmpty) return null;
      return _fromBackendJson(items.first);
    } on NotFoundException {
      return null;
    }
  }

  @override
  Future<BusinessProfile> saveBusinessProfile(BusinessProfile profile) async {
    final payload = <String, dynamic>{
      'businessName': profile.businessName,
      'industry': profile.businessCategory,
      'businessCategory': profile.businessCategory,
      'description': profile.description,
      'targetMarket': profile.targetLocation,
      'location': profile.targetLocation,
      'goals': profile.marketingObjectives,
      'targetAudience': profile.targetAudience,
      'contentStyle': profile.brandTone,
    };

    final raw = profile.id != null
        ? await _apiClient.patch<dynamic>(
            ApiEndpoints.businessProfileById(profile.id!),
            data: payload,
          )
        : await _apiClient.post<dynamic>(
            ApiEndpoints.businessProfiles,
            data: payload,
          );

    return _fromBackendJson(raw as Map<String, dynamic>);
  }

  List<Map<String, dynamic>> _extractList(dynamic raw) {
    if (raw is List) return raw.cast<Map<String, dynamic>>();
    if (raw is Map<String, dynamic> && raw['items'] is List) {
      return (raw['items'] as List).cast<Map<String, dynamic>>();
    }
    return const [];
  }

  BusinessProfile _fromBackendJson(Map<String, dynamic> json) {
    return BusinessProfile(
      id: json['id']?.toString(),
      businessName: (json['businessName'] ?? '').toString(),
      businessCategory:
          (json['businessCategory'] ?? json['industry'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      targetAudience: (json['targetAudience'] ?? '').toString(),
      targetLocation:
          (json['location'] ?? json['targetMarket'] ?? '').toString(),
      marketingObjectives: (json['goals'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      brandTone: (json['contentStyle'] ?? 'Professional & Helpful').toString(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString())
          : null,
    );
  }
}
