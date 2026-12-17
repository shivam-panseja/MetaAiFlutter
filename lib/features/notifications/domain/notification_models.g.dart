// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) =>
    _AppNotification(
      id: json['id'] as String,
      type: $enumDecode(_$NotificationTypeEnumMap, json['type']),
      title: json['title'] as String,
      body: json['body'] as String,
      read: json['read'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      targetRoute: json['targetRoute'] as String?,
    );

Map<String, dynamic> _$AppNotificationToJson(_AppNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$NotificationTypeEnumMap[instance.type]!,
      'title': instance.title,
      'body': instance.body,
      'read': instance.read,
      'createdAt': instance.createdAt.toIso8601String(),
      'targetRoute': instance.targetRoute,
    };

const _$NotificationTypeEnumMap = {
  NotificationType.researchCompleted: 'RESEARCH_COMPLETED',
  NotificationType.trendDiscovered: 'TREND_DISCOVERED',
  NotificationType.aiRecommendation: 'AI_RECOMMENDATION',
  NotificationType.campaignUpdate: 'CAMPAIGN_UPDATE',
  NotificationType.pendingApproval: 'PENDING_APPROVAL',
  NotificationType.instagramConnectionIssue: 'INSTAGRAM_CONNECTION_ISSUE',
  NotificationType.scheduledContentReminder: 'SCHEDULED_CONTENT_REMINDER',
};

_NotificationPreferences _$NotificationPreferencesFromJson(
  Map<String, dynamic> json,
) => _NotificationPreferences(
  researchCompleted: json['researchCompleted'] as bool? ?? true,
  newTrends: json['newTrends'] as bool? ?? true,
  aiRecommendations: json['aiRecommendations'] as bool? ?? true,
  campaignUpdates: json['campaignUpdates'] as bool? ?? true,
  pendingApprovals: json['pendingApprovals'] as bool? ?? true,
  instagramConnectionIssues: json['instagramConnectionIssues'] as bool? ?? true,
  scheduledContentReminders: json['scheduledContentReminders'] as bool? ?? true,
);

Map<String, dynamic> _$NotificationPreferencesToJson(
  _NotificationPreferences instance,
) => <String, dynamic>{
  'researchCompleted': instance.researchCompleted,
  'newTrends': instance.newTrends,
  'aiRecommendations': instance.aiRecommendations,
  'campaignUpdates': instance.campaignUpdates,
  'pendingApprovals': instance.pendingApprovals,
  'instagramConnectionIssues': instance.instagramConnectionIssues,
  'scheduledContentReminders': instance.scheduledContentReminders,
};
