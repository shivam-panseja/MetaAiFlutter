// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instagram_account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InstagramAccount _$InstagramAccountFromJson(Map<String, dynamic> json) =>
    _InstagramAccount(
      id: json['id'] as String,
      username: json['username'] as String,
      name: json['name'] as String?,
      profilePictureUrl: json['profilePictureUrl'] as String?,
      accountType: $enumDecode(
        _$InstagramAccountTypeEnumMap,
        json['accountType'],
      ),
      connectionStatus: $enumDecode(
        _$InstagramConnectionStatusEnumMap,
        json['connectionStatus'],
      ),
      grantedPermissions:
          (json['grantedPermissions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      followersCount: (json['followersCount'] as num?)?.toInt(),
      followingCount: (json['followingCount'] as num?)?.toInt(),
      mediaCount: (json['mediaCount'] as num?)?.toInt(),
      engagementRate: (json['engagementRate'] as num?)?.toDouble(),
      lastSyncedAt: json['lastSyncedAt'] == null
          ? null
          : DateTime.parse(json['lastSyncedAt'] as String),
      statusMessage: json['statusMessage'] as String?,
    );

Map<String, dynamic> _$InstagramAccountToJson(_InstagramAccount instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'name': instance.name,
      'profilePictureUrl': instance.profilePictureUrl,
      'accountType': _$InstagramAccountTypeEnumMap[instance.accountType]!,
      'connectionStatus':
          _$InstagramConnectionStatusEnumMap[instance.connectionStatus]!,
      'grantedPermissions': instance.grantedPermissions,
      'followersCount': instance.followersCount,
      'followingCount': instance.followingCount,
      'mediaCount': instance.mediaCount,
      'engagementRate': instance.engagementRate,
      'lastSyncedAt': instance.lastSyncedAt?.toIso8601String(),
      'statusMessage': instance.statusMessage,
    };

const _$InstagramAccountTypeEnumMap = {
  InstagramAccountType.business: 'BUSINESS',
  InstagramAccountType.creator: 'CREATOR',
  InstagramAccountType.personal: 'PERSONAL',
};

const _$InstagramConnectionStatusEnumMap = {
  InstagramConnectionStatus.connected: 'CONNECTED',
  InstagramConnectionStatus.tokenExpiring: 'TOKEN_EXPIRING',
  InstagramConnectionStatus.disconnected: 'DISCONNECTED',
  InstagramConnectionStatus.error: 'ERROR',
};

_OAuthInitiationResult _$OAuthInitiationResultFromJson(
  Map<String, dynamic> json,
) => _OAuthInitiationResult(
  authorizationUrl: json['authorizationUrl'] as String,
  state: json['state'] as String,
);

Map<String, dynamic> _$OAuthInitiationResultToJson(
  _OAuthInitiationResult instance,
) => <String, dynamic>{
  'authorizationUrl': instance.authorizationUrl,
  'state': instance.state,
};
