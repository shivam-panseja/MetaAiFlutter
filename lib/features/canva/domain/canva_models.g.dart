// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'canva_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CanvaConnectionStatus _$CanvaConnectionStatusFromJson(
  Map<String, dynamic> json,
) => _CanvaConnectionStatus(
  connected: json['connected'] as bool,
  displayName: json['displayName'] as String?,
  workspaceName: json['workspaceName'] as String?,
  connectedAt: json['connectedAt'] == null
      ? null
      : DateTime.parse(json['connectedAt'] as String),
);

Map<String, dynamic> _$CanvaConnectionStatusToJson(
  _CanvaConnectionStatus instance,
) => <String, dynamic>{
  'connected': instance.connected,
  'displayName': instance.displayName,
  'workspaceName': instance.workspaceName,
  'connectedAt': instance.connectedAt?.toIso8601String(),
};

_CanvaDesign _$CanvaDesignFromJson(Map<String, dynamic> json) => _CanvaDesign(
  id: json['id'] as String,
  title: json['title'] as String,
  thumbnailUrl: json['thumbnailUrl'] as String?,
  editUrl: json['editUrl'] as String,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$CanvaDesignToJson(_CanvaDesign instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'thumbnailUrl': instance.thumbnailUrl,
      'editUrl': instance.editUrl,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
