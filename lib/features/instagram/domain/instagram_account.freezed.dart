// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'instagram_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InstagramAccount {

 String get id; String get username; String? get name; String? get profilePictureUrl; InstagramAccountType get accountType; InstagramConnectionStatus get connectionStatus; List<String> get grantedPermissions; int? get followersCount; int? get followingCount; int? get mediaCount; double? get engagementRate; DateTime? get lastSyncedAt; String? get statusMessage;
/// Create a copy of InstagramAccount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InstagramAccountCopyWith<InstagramAccount> get copyWith => _$InstagramAccountCopyWithImpl<InstagramAccount>(this as InstagramAccount, _$identity);

  /// Serializes this InstagramAccount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InstagramAccount&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.name, name) || other.name == name)&&(identical(other.profilePictureUrl, profilePictureUrl) || other.profilePictureUrl == profilePictureUrl)&&(identical(other.accountType, accountType) || other.accountType == accountType)&&(identical(other.connectionStatus, connectionStatus) || other.connectionStatus == connectionStatus)&&const DeepCollectionEquality().equals(other.grantedPermissions, grantedPermissions)&&(identical(other.followersCount, followersCount) || other.followersCount == followersCount)&&(identical(other.followingCount, followingCount) || other.followingCount == followingCount)&&(identical(other.mediaCount, mediaCount) || other.mediaCount == mediaCount)&&(identical(other.engagementRate, engagementRate) || other.engagementRate == engagementRate)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt)&&(identical(other.statusMessage, statusMessage) || other.statusMessage == statusMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,name,profilePictureUrl,accountType,connectionStatus,const DeepCollectionEquality().hash(grantedPermissions),followersCount,followingCount,mediaCount,engagementRate,lastSyncedAt,statusMessage);

@override
String toString() {
  return 'InstagramAccount(id: $id, username: $username, name: $name, profilePictureUrl: $profilePictureUrl, accountType: $accountType, connectionStatus: $connectionStatus, grantedPermissions: $grantedPermissions, followersCount: $followersCount, followingCount: $followingCount, mediaCount: $mediaCount, engagementRate: $engagementRate, lastSyncedAt: $lastSyncedAt, statusMessage: $statusMessage)';
}


}

/// @nodoc
abstract mixin class $InstagramAccountCopyWith<$Res>  {
  factory $InstagramAccountCopyWith(InstagramAccount value, $Res Function(InstagramAccount) _then) = _$InstagramAccountCopyWithImpl;
@useResult
$Res call({
 String id, String username, String? name, String? profilePictureUrl, InstagramAccountType accountType, InstagramConnectionStatus connectionStatus, List<String> grantedPermissions, int? followersCount, int? followingCount, int? mediaCount, double? engagementRate, DateTime? lastSyncedAt, String? statusMessage
});




}
/// @nodoc
class _$InstagramAccountCopyWithImpl<$Res>
    implements $InstagramAccountCopyWith<$Res> {
  _$InstagramAccountCopyWithImpl(this._self, this._then);

  final InstagramAccount _self;
  final $Res Function(InstagramAccount) _then;

/// Create a copy of InstagramAccount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? name = freezed,Object? profilePictureUrl = freezed,Object? accountType = null,Object? connectionStatus = null,Object? grantedPermissions = null,Object? followersCount = freezed,Object? followingCount = freezed,Object? mediaCount = freezed,Object? engagementRate = freezed,Object? lastSyncedAt = freezed,Object? statusMessage = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,profilePictureUrl: freezed == profilePictureUrl ? _self.profilePictureUrl : profilePictureUrl // ignore: cast_nullable_to_non_nullable
as String?,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as InstagramAccountType,connectionStatus: null == connectionStatus ? _self.connectionStatus : connectionStatus // ignore: cast_nullable_to_non_nullable
as InstagramConnectionStatus,grantedPermissions: null == grantedPermissions ? _self.grantedPermissions : grantedPermissions // ignore: cast_nullable_to_non_nullable
as List<String>,followersCount: freezed == followersCount ? _self.followersCount : followersCount // ignore: cast_nullable_to_non_nullable
as int?,followingCount: freezed == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int?,mediaCount: freezed == mediaCount ? _self.mediaCount : mediaCount // ignore: cast_nullable_to_non_nullable
as int?,engagementRate: freezed == engagementRate ? _self.engagementRate : engagementRate // ignore: cast_nullable_to_non_nullable
as double?,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,statusMessage: freezed == statusMessage ? _self.statusMessage : statusMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InstagramAccount].
extension InstagramAccountPatterns on InstagramAccount {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InstagramAccount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InstagramAccount() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InstagramAccount value)  $default,){
final _that = this;
switch (_that) {
case _InstagramAccount():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InstagramAccount value)?  $default,){
final _that = this;
switch (_that) {
case _InstagramAccount() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username,  String? name,  String? profilePictureUrl,  InstagramAccountType accountType,  InstagramConnectionStatus connectionStatus,  List<String> grantedPermissions,  int? followersCount,  int? followingCount,  int? mediaCount,  double? engagementRate,  DateTime? lastSyncedAt,  String? statusMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InstagramAccount() when $default != null:
return $default(_that.id,_that.username,_that.name,_that.profilePictureUrl,_that.accountType,_that.connectionStatus,_that.grantedPermissions,_that.followersCount,_that.followingCount,_that.mediaCount,_that.engagementRate,_that.lastSyncedAt,_that.statusMessage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username,  String? name,  String? profilePictureUrl,  InstagramAccountType accountType,  InstagramConnectionStatus connectionStatus,  List<String> grantedPermissions,  int? followersCount,  int? followingCount,  int? mediaCount,  double? engagementRate,  DateTime? lastSyncedAt,  String? statusMessage)  $default,) {final _that = this;
switch (_that) {
case _InstagramAccount():
return $default(_that.id,_that.username,_that.name,_that.profilePictureUrl,_that.accountType,_that.connectionStatus,_that.grantedPermissions,_that.followersCount,_that.followingCount,_that.mediaCount,_that.engagementRate,_that.lastSyncedAt,_that.statusMessage);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username,  String? name,  String? profilePictureUrl,  InstagramAccountType accountType,  InstagramConnectionStatus connectionStatus,  List<String> grantedPermissions,  int? followersCount,  int? followingCount,  int? mediaCount,  double? engagementRate,  DateTime? lastSyncedAt,  String? statusMessage)?  $default,) {final _that = this;
switch (_that) {
case _InstagramAccount() when $default != null:
return $default(_that.id,_that.username,_that.name,_that.profilePictureUrl,_that.accountType,_that.connectionStatus,_that.grantedPermissions,_that.followersCount,_that.followingCount,_that.mediaCount,_that.engagementRate,_that.lastSyncedAt,_that.statusMessage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InstagramAccount extends InstagramAccount {
  const _InstagramAccount({required this.id, required this.username, this.name, this.profilePictureUrl, required this.accountType, required this.connectionStatus, final  List<String> grantedPermissions = const <String>[], this.followersCount, this.followingCount, this.mediaCount, this.engagementRate, this.lastSyncedAt, this.statusMessage}): _grantedPermissions = grantedPermissions,super._();
  factory _InstagramAccount.fromJson(Map<String, dynamic> json) => _$InstagramAccountFromJson(json);

@override final  String id;
@override final  String username;
@override final  String? name;
@override final  String? profilePictureUrl;
@override final  InstagramAccountType accountType;
@override final  InstagramConnectionStatus connectionStatus;
 final  List<String> _grantedPermissions;
@override@JsonKey() List<String> get grantedPermissions {
  if (_grantedPermissions is EqualUnmodifiableListView) return _grantedPermissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_grantedPermissions);
}

@override final  int? followersCount;
@override final  int? followingCount;
@override final  int? mediaCount;
@override final  double? engagementRate;
@override final  DateTime? lastSyncedAt;
@override final  String? statusMessage;

/// Create a copy of InstagramAccount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InstagramAccountCopyWith<_InstagramAccount> get copyWith => __$InstagramAccountCopyWithImpl<_InstagramAccount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InstagramAccountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InstagramAccount&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.name, name) || other.name == name)&&(identical(other.profilePictureUrl, profilePictureUrl) || other.profilePictureUrl == profilePictureUrl)&&(identical(other.accountType, accountType) || other.accountType == accountType)&&(identical(other.connectionStatus, connectionStatus) || other.connectionStatus == connectionStatus)&&const DeepCollectionEquality().equals(other._grantedPermissions, _grantedPermissions)&&(identical(other.followersCount, followersCount) || other.followersCount == followersCount)&&(identical(other.followingCount, followingCount) || other.followingCount == followingCount)&&(identical(other.mediaCount, mediaCount) || other.mediaCount == mediaCount)&&(identical(other.engagementRate, engagementRate) || other.engagementRate == engagementRate)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt)&&(identical(other.statusMessage, statusMessage) || other.statusMessage == statusMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,name,profilePictureUrl,accountType,connectionStatus,const DeepCollectionEquality().hash(_grantedPermissions),followersCount,followingCount,mediaCount,engagementRate,lastSyncedAt,statusMessage);

@override
String toString() {
  return 'InstagramAccount(id: $id, username: $username, name: $name, profilePictureUrl: $profilePictureUrl, accountType: $accountType, connectionStatus: $connectionStatus, grantedPermissions: $grantedPermissions, followersCount: $followersCount, followingCount: $followingCount, mediaCount: $mediaCount, engagementRate: $engagementRate, lastSyncedAt: $lastSyncedAt, statusMessage: $statusMessage)';
}


}

/// @nodoc
abstract mixin class _$InstagramAccountCopyWith<$Res> implements $InstagramAccountCopyWith<$Res> {
  factory _$InstagramAccountCopyWith(_InstagramAccount value, $Res Function(_InstagramAccount) _then) = __$InstagramAccountCopyWithImpl;
@override @useResult
$Res call({
 String id, String username, String? name, String? profilePictureUrl, InstagramAccountType accountType, InstagramConnectionStatus connectionStatus, List<String> grantedPermissions, int? followersCount, int? followingCount, int? mediaCount, double? engagementRate, DateTime? lastSyncedAt, String? statusMessage
});




}
/// @nodoc
class __$InstagramAccountCopyWithImpl<$Res>
    implements _$InstagramAccountCopyWith<$Res> {
  __$InstagramAccountCopyWithImpl(this._self, this._then);

  final _InstagramAccount _self;
  final $Res Function(_InstagramAccount) _then;

/// Create a copy of InstagramAccount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? name = freezed,Object? profilePictureUrl = freezed,Object? accountType = null,Object? connectionStatus = null,Object? grantedPermissions = null,Object? followersCount = freezed,Object? followingCount = freezed,Object? mediaCount = freezed,Object? engagementRate = freezed,Object? lastSyncedAt = freezed,Object? statusMessage = freezed,}) {
  return _then(_InstagramAccount(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,profilePictureUrl: freezed == profilePictureUrl ? _self.profilePictureUrl : profilePictureUrl // ignore: cast_nullable_to_non_nullable
as String?,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as InstagramAccountType,connectionStatus: null == connectionStatus ? _self.connectionStatus : connectionStatus // ignore: cast_nullable_to_non_nullable
as InstagramConnectionStatus,grantedPermissions: null == grantedPermissions ? _self._grantedPermissions : grantedPermissions // ignore: cast_nullable_to_non_nullable
as List<String>,followersCount: freezed == followersCount ? _self.followersCount : followersCount // ignore: cast_nullable_to_non_nullable
as int?,followingCount: freezed == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int?,mediaCount: freezed == mediaCount ? _self.mediaCount : mediaCount // ignore: cast_nullable_to_non_nullable
as int?,engagementRate: freezed == engagementRate ? _self.engagementRate : engagementRate // ignore: cast_nullable_to_non_nullable
as double?,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,statusMessage: freezed == statusMessage ? _self.statusMessage : statusMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OAuthInitiationResult {

 String get authorizationUrl; String get state;
/// Create a copy of OAuthInitiationResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OAuthInitiationResultCopyWith<OAuthInitiationResult> get copyWith => _$OAuthInitiationResultCopyWithImpl<OAuthInitiationResult>(this as OAuthInitiationResult, _$identity);

  /// Serializes this OAuthInitiationResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OAuthInitiationResult&&(identical(other.authorizationUrl, authorizationUrl) || other.authorizationUrl == authorizationUrl)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,authorizationUrl,state);

@override
String toString() {
  return 'OAuthInitiationResult(authorizationUrl: $authorizationUrl, state: $state)';
}


}

/// @nodoc
abstract mixin class $OAuthInitiationResultCopyWith<$Res>  {
  factory $OAuthInitiationResultCopyWith(OAuthInitiationResult value, $Res Function(OAuthInitiationResult) _then) = _$OAuthInitiationResultCopyWithImpl;
@useResult
$Res call({
 String authorizationUrl, String state
});




}
/// @nodoc
class _$OAuthInitiationResultCopyWithImpl<$Res>
    implements $OAuthInitiationResultCopyWith<$Res> {
  _$OAuthInitiationResultCopyWithImpl(this._self, this._then);

  final OAuthInitiationResult _self;
  final $Res Function(OAuthInitiationResult) _then;

/// Create a copy of OAuthInitiationResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authorizationUrl = null,Object? state = null,}) {
  return _then(_self.copyWith(
authorizationUrl: null == authorizationUrl ? _self.authorizationUrl : authorizationUrl // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OAuthInitiationResult].
extension OAuthInitiationResultPatterns on OAuthInitiationResult {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OAuthInitiationResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OAuthInitiationResult() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OAuthInitiationResult value)  $default,){
final _that = this;
switch (_that) {
case _OAuthInitiationResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OAuthInitiationResult value)?  $default,){
final _that = this;
switch (_that) {
case _OAuthInitiationResult() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String authorizationUrl,  String state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OAuthInitiationResult() when $default != null:
return $default(_that.authorizationUrl,_that.state);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String authorizationUrl,  String state)  $default,) {final _that = this;
switch (_that) {
case _OAuthInitiationResult():
return $default(_that.authorizationUrl,_that.state);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String authorizationUrl,  String state)?  $default,) {final _that = this;
switch (_that) {
case _OAuthInitiationResult() when $default != null:
return $default(_that.authorizationUrl,_that.state);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OAuthInitiationResult implements OAuthInitiationResult {
  const _OAuthInitiationResult({required this.authorizationUrl, required this.state});
  factory _OAuthInitiationResult.fromJson(Map<String, dynamic> json) => _$OAuthInitiationResultFromJson(json);

@override final  String authorizationUrl;
@override final  String state;

/// Create a copy of OAuthInitiationResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OAuthInitiationResultCopyWith<_OAuthInitiationResult> get copyWith => __$OAuthInitiationResultCopyWithImpl<_OAuthInitiationResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OAuthInitiationResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OAuthInitiationResult&&(identical(other.authorizationUrl, authorizationUrl) || other.authorizationUrl == authorizationUrl)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,authorizationUrl,state);

@override
String toString() {
  return 'OAuthInitiationResult(authorizationUrl: $authorizationUrl, state: $state)';
}


}

/// @nodoc
abstract mixin class _$OAuthInitiationResultCopyWith<$Res> implements $OAuthInitiationResultCopyWith<$Res> {
  factory _$OAuthInitiationResultCopyWith(_OAuthInitiationResult value, $Res Function(_OAuthInitiationResult) _then) = __$OAuthInitiationResultCopyWithImpl;
@override @useResult
$Res call({
 String authorizationUrl, String state
});




}
/// @nodoc
class __$OAuthInitiationResultCopyWithImpl<$Res>
    implements _$OAuthInitiationResultCopyWith<$Res> {
  __$OAuthInitiationResultCopyWithImpl(this._self, this._then);

  final _OAuthInitiationResult _self;
  final $Res Function(_OAuthInitiationResult) _then;

/// Create a copy of OAuthInitiationResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authorizationUrl = null,Object? state = null,}) {
  return _then(_OAuthInitiationResult(
authorizationUrl: null == authorizationUrl ? _self.authorizationUrl : authorizationUrl // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
