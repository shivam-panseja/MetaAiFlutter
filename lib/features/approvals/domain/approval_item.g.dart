// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approval_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApprovalItem _$ApprovalItemFromJson(Map<String, dynamic> json) =>
    _ApprovalItem(
      id: json['id'] as String,
      actionType: json['actionType'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      editableCaption: json['editableCaption'] as String?,
      aiRationale: json['aiRationale'] as String,
      status: $enumDecode(_$ApprovalStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$ApprovalItemToJson(_ApprovalItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'actionType': instance.actionType,
      'title': instance.title,
      'summary': instance.summary,
      'editableCaption': instance.editableCaption,
      'aiRationale': instance.aiRationale,
      'status': _$ApprovalStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$ApprovalStatusEnumMap = {
  ApprovalStatus.pending: 'PENDING',
  ApprovalStatus.approved: 'APPROVED',
  ApprovalStatus.rejected: 'REJECTED',
  ApprovalStatus.draft: 'DRAFT',
};
