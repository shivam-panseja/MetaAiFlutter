import 'package:freezed_annotation/freezed_annotation.dart';

part 'instagram_account.freezed.dart';
part 'instagram_account.g.dart';

enum InstagramAccountType {
  @JsonValue('BUSINESS')
  business,
  @JsonValue('CREATOR')
  creator,
  @JsonValue('PERSONAL')
  personal,
}

enum InstagramConnectionStatus {
  @JsonValue('CONNECTED')
  connected,
  @JsonValue('TOKEN_EXPIRING')
  tokenExpiring,
  @JsonValue('DISCONNECTED')
  disconnected,
  @JsonValue('ERROR')
  error,
}

@freezed
abstract class InstagramAccount with _$InstagramAccount {
  const InstagramAccount._();

  const factory InstagramAccount({
    required String id,
    required String username,
    String? name,
    String? profilePictureUrl,
    required InstagramAccountType accountType,
    required InstagramConnectionStatus connectionStatus,
    @Default(<String>[]) List<String> grantedPermissions,
    int? followersCount,
    int? followingCount,
    int? mediaCount,
    double? engagementRate,
    DateTime? lastSyncedAt,
    String? statusMessage,
  }) = _InstagramAccount;

  bool get isSupportedForMvp => accountType != InstagramAccountType.personal;

  bool get isConnected =>
      connectionStatus == InstagramConnectionStatus.connected ||
      connectionStatus == InstagramConnectionStatus.tokenExpiring;

  factory InstagramAccount.fromJson(Map<String, dynamic> json) =>
      _$InstagramAccountFromJson(json);
}

@freezed
abstract class OAuthInitiationResult with _$OAuthInitiationResult {
  const factory OAuthInitiationResult({
    required String authorizationUrl,
    required String state,
  }) = _OAuthInitiationResult;

  factory OAuthInitiationResult.fromJson(Map<String, dynamic> json) =>
      _$OAuthInitiationResultFromJson(json);
}
