// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BusinessProfile _$BusinessProfileFromJson(Map<String, dynamic> json) =>
    _BusinessProfile(
      id: json['id'] as String?,
      businessName: json['businessName'] as String,
      businessCategory: json['businessCategory'] as String,
      relatedNiches:
          (json['relatedNiches'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      description: json['description'] as String,
      productsAndServices:
          (json['productsAndServices'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      targetAudience: json['targetAudience'] as String,
      targetLocation: json['targetLocation'] as String,
      marketingObjectives:
          (json['marketingObjectives'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      monthlyBudget: (json['monthlyBudget'] as num?)?.toDouble(),
      budgetCurrency: json['budgetCurrency'] as String? ?? 'USD',
      competitorHandles:
          (json['competitorHandles'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      brandTone: json['brandTone'] as String,
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$BusinessProfileToJson(_BusinessProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'businessName': instance.businessName,
      'businessCategory': instance.businessCategory,
      'relatedNiches': instance.relatedNiches,
      'description': instance.description,
      'productsAndServices': instance.productsAndServices,
      'targetAudience': instance.targetAudience,
      'targetLocation': instance.targetLocation,
      'marketingObjectives': instance.marketingObjectives,
      'monthlyBudget': instance.monthlyBudget,
      'budgetCurrency': instance.budgetCurrency,
      'competitorHandles': instance.competitorHandles,
      'brandTone': instance.brandTone,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
