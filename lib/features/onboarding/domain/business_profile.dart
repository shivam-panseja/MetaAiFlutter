import 'package:freezed_annotation/freezed_annotation.dart';

part 'business_profile.freezed.dart';
part 'business_profile.g.dart';

@freezed
abstract class BusinessProfile with _$BusinessProfile {
  const factory BusinessProfile({
    String? id,
    required String businessName,
    required String businessCategory,
    @Default(<String>[]) List<String> relatedNiches,
    required String description,
    @Default(<String>[]) List<String> productsAndServices,
    required String targetAudience,
    required String targetLocation,
    @Default(<String>[]) List<String> marketingObjectives,
    double? monthlyBudget,
    @Default('USD') String budgetCurrency,
    @Default(<String>[]) List<String> competitorHandles,
    required String brandTone,
    DateTime? updatedAt,
  }) = _BusinessProfile;

  factory BusinessProfile.fromJson(Map<String, dynamic> json) =>
      _$BusinessProfileFromJson(json);
}
