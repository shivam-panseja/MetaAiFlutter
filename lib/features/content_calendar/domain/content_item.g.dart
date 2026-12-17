// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContentItem _$ContentItemFromJson(Map<String, dynamic> json) => _ContentItem(
  id: json['id'] as String,
  title: json['title'] as String,
  format: json['format'] as String,
  status: $enumDecode(_$ContentStatusEnumMap, json['status']),
  caption: json['caption'] as String?,
  cta: json['cta'] as String?,
  hashtags:
      (json['hashtags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  scheduledAt: json['scheduledAt'] == null
      ? null
      : DateTime.parse(json['scheduledAt'] as String),
  isAiSuggestion: json['isAiSuggestion'] as bool? ?? false,
  canvaDesignId: json['canvaDesignId'] as String?,
  canvaDesignTitle: json['canvaDesignTitle'] as String?,
  canvaPreviewUrl: json['canvaPreviewUrl'] as String?,
  campaignId: json['campaignId'] as String?,
);

Map<String, dynamic> _$ContentItemToJson(_ContentItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'format': instance.format,
      'status': _$ContentStatusEnumMap[instance.status]!,
      'caption': instance.caption,
      'cta': instance.cta,
      'hashtags': instance.hashtags,
      'scheduledAt': instance.scheduledAt?.toIso8601String(),
      'isAiSuggestion': instance.isAiSuggestion,
      'canvaDesignId': instance.canvaDesignId,
      'canvaDesignTitle': instance.canvaDesignTitle,
      'canvaPreviewUrl': instance.canvaPreviewUrl,
      'campaignId': instance.campaignId,
    };

const _$ContentStatusEnumMap = {
  ContentStatus.idea: 'IDEA',
  ContentStatus.researching: 'RESEARCHING',
  ContentStatus.draft: 'DRAFT',
  ContentStatus.awaitingApproval: 'AWAITING_APPROVAL',
  ContentStatus.approved: 'APPROVED',
  ContentStatus.published: 'PUBLISHED',
};
