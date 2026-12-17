// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'canva_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CanvaConnectionStatus {

 bool get connected; String? get displayName; String? get workspaceName; DateTime? get connectedAt;
/// Create a copy of CanvaConnectionStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CanvaConnectionStatusCopyWith<CanvaConnectionStatus> get copyWith => _$CanvaConnectionStatusCopyWithImpl<CanvaConnectionStatus>(this as CanvaConnectionStatus, _$identity);

  /// Serializes this CanvaConnectionStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CanvaConnectionStatus&&(identical(other.connected, connected) || other.connected == connected)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName)&&(identical(other.connectedAt, connectedAt) || other.connectedAt == connectedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,connected,displayName,workspaceName,connectedAt);

@override
String toString() {
  return 'CanvaConnectionStatus(connected: $connected, displayName: $displayName, workspaceName: $workspaceName, connectedAt: $connectedAt)';
}


}

/// @nodoc
abstract mixin class $CanvaConnectionStatusCopyWith<$Res>  {
  factory $CanvaConnectionStatusCopyWith(CanvaConnectionStatus value, $Res Function(CanvaConnectionStatus) _then) = _$CanvaConnectionStatusCopyWithImpl;
@useResult
$Res call({
 bool connected, String? displayName, String? workspaceName, DateTime? connectedAt
});




}
/// @nodoc
class _$CanvaConnectionStatusCopyWithImpl<$Res>
    implements $CanvaConnectionStatusCopyWith<$Res> {
  _$CanvaConnectionStatusCopyWithImpl(this._self, this._then);

  final CanvaConnectionStatus _self;
  final $Res Function(CanvaConnectionStatus) _then;

/// Create a copy of CanvaConnectionStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? connected = null,Object? displayName = freezed,Object? workspaceName = freezed,Object? connectedAt = freezed,}) {
  return _then(_self.copyWith(
connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,workspaceName: freezed == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String?,connectedAt: freezed == connectedAt ? _self.connectedAt : connectedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CanvaConnectionStatus].
extension CanvaConnectionStatusPatterns on CanvaConnectionStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CanvaConnectionStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CanvaConnectionStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CanvaConnectionStatus value)  $default,){
final _that = this;
switch (_that) {
case _CanvaConnectionStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CanvaConnectionStatus value)?  $default,){
final _that = this;
switch (_that) {
case _CanvaConnectionStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool connected,  String? displayName,  String? workspaceName,  DateTime? connectedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CanvaConnectionStatus() when $default != null:
return $default(_that.connected,_that.displayName,_that.workspaceName,_that.connectedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool connected,  String? displayName,  String? workspaceName,  DateTime? connectedAt)  $default,) {final _that = this;
switch (_that) {
case _CanvaConnectionStatus():
return $default(_that.connected,_that.displayName,_that.workspaceName,_that.connectedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool connected,  String? displayName,  String? workspaceName,  DateTime? connectedAt)?  $default,) {final _that = this;
switch (_that) {
case _CanvaConnectionStatus() when $default != null:
return $default(_that.connected,_that.displayName,_that.workspaceName,_that.connectedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CanvaConnectionStatus implements CanvaConnectionStatus {
  const _CanvaConnectionStatus({required this.connected, this.displayName, this.workspaceName, this.connectedAt});
  factory _CanvaConnectionStatus.fromJson(Map<String, dynamic> json) => _$CanvaConnectionStatusFromJson(json);

@override final  bool connected;
@override final  String? displayName;
@override final  String? workspaceName;
@override final  DateTime? connectedAt;

/// Create a copy of CanvaConnectionStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CanvaConnectionStatusCopyWith<_CanvaConnectionStatus> get copyWith => __$CanvaConnectionStatusCopyWithImpl<_CanvaConnectionStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CanvaConnectionStatusToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CanvaConnectionStatus&&(identical(other.connected, connected) || other.connected == connected)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName)&&(identical(other.connectedAt, connectedAt) || other.connectedAt == connectedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,connected,displayName,workspaceName,connectedAt);

@override
String toString() {
  return 'CanvaConnectionStatus(connected: $connected, displayName: $displayName, workspaceName: $workspaceName, connectedAt: $connectedAt)';
}


}

/// @nodoc
abstract mixin class _$CanvaConnectionStatusCopyWith<$Res> implements $CanvaConnectionStatusCopyWith<$Res> {
  factory _$CanvaConnectionStatusCopyWith(_CanvaConnectionStatus value, $Res Function(_CanvaConnectionStatus) _then) = __$CanvaConnectionStatusCopyWithImpl;
@override @useResult
$Res call({
 bool connected, String? displayName, String? workspaceName, DateTime? connectedAt
});




}
/// @nodoc
class __$CanvaConnectionStatusCopyWithImpl<$Res>
    implements _$CanvaConnectionStatusCopyWith<$Res> {
  __$CanvaConnectionStatusCopyWithImpl(this._self, this._then);

  final _CanvaConnectionStatus _self;
  final $Res Function(_CanvaConnectionStatus) _then;

/// Create a copy of CanvaConnectionStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? connected = null,Object? displayName = freezed,Object? workspaceName = freezed,Object? connectedAt = freezed,}) {
  return _then(_CanvaConnectionStatus(
connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,workspaceName: freezed == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String?,connectedAt: freezed == connectedAt ? _self.connectedAt : connectedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$CanvaDesign {

 String get id; String get title; String? get thumbnailUrl; String get editUrl; DateTime? get updatedAt;
/// Create a copy of CanvaDesign
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CanvaDesignCopyWith<CanvaDesign> get copyWith => _$CanvaDesignCopyWithImpl<CanvaDesign>(this as CanvaDesign, _$identity);

  /// Serializes this CanvaDesign to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CanvaDesign&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.editUrl, editUrl) || other.editUrl == editUrl)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,thumbnailUrl,editUrl,updatedAt);

@override
String toString() {
  return 'CanvaDesign(id: $id, title: $title, thumbnailUrl: $thumbnailUrl, editUrl: $editUrl, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $CanvaDesignCopyWith<$Res>  {
  factory $CanvaDesignCopyWith(CanvaDesign value, $Res Function(CanvaDesign) _then) = _$CanvaDesignCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? thumbnailUrl, String editUrl, DateTime? updatedAt
});




}
/// @nodoc
class _$CanvaDesignCopyWithImpl<$Res>
    implements $CanvaDesignCopyWith<$Res> {
  _$CanvaDesignCopyWithImpl(this._self, this._then);

  final CanvaDesign _self;
  final $Res Function(CanvaDesign) _then;

/// Create a copy of CanvaDesign
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? thumbnailUrl = freezed,Object? editUrl = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,editUrl: null == editUrl ? _self.editUrl : editUrl // ignore: cast_nullable_to_non_nullable
as String,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CanvaDesign].
extension CanvaDesignPatterns on CanvaDesign {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CanvaDesign value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CanvaDesign() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CanvaDesign value)  $default,){
final _that = this;
switch (_that) {
case _CanvaDesign():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CanvaDesign value)?  $default,){
final _that = this;
switch (_that) {
case _CanvaDesign() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? thumbnailUrl,  String editUrl,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CanvaDesign() when $default != null:
return $default(_that.id,_that.title,_that.thumbnailUrl,_that.editUrl,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? thumbnailUrl,  String editUrl,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CanvaDesign():
return $default(_that.id,_that.title,_that.thumbnailUrl,_that.editUrl,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? thumbnailUrl,  String editUrl,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CanvaDesign() when $default != null:
return $default(_that.id,_that.title,_that.thumbnailUrl,_that.editUrl,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CanvaDesign implements CanvaDesign {
  const _CanvaDesign({required this.id, required this.title, this.thumbnailUrl, required this.editUrl, this.updatedAt});
  factory _CanvaDesign.fromJson(Map<String, dynamic> json) => _$CanvaDesignFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? thumbnailUrl;
@override final  String editUrl;
@override final  DateTime? updatedAt;

/// Create a copy of CanvaDesign
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CanvaDesignCopyWith<_CanvaDesign> get copyWith => __$CanvaDesignCopyWithImpl<_CanvaDesign>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CanvaDesignToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CanvaDesign&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.editUrl, editUrl) || other.editUrl == editUrl)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,thumbnailUrl,editUrl,updatedAt);

@override
String toString() {
  return 'CanvaDesign(id: $id, title: $title, thumbnailUrl: $thumbnailUrl, editUrl: $editUrl, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CanvaDesignCopyWith<$Res> implements $CanvaDesignCopyWith<$Res> {
  factory _$CanvaDesignCopyWith(_CanvaDesign value, $Res Function(_CanvaDesign) _then) = __$CanvaDesignCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? thumbnailUrl, String editUrl, DateTime? updatedAt
});




}
/// @nodoc
class __$CanvaDesignCopyWithImpl<$Res>
    implements _$CanvaDesignCopyWith<$Res> {
  __$CanvaDesignCopyWithImpl(this._self, this._then);

  final _CanvaDesign _self;
  final $Res Function(_CanvaDesign) _then;

/// Create a copy of CanvaDesign
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? thumbnailUrl = freezed,Object? editUrl = null,Object? updatedAt = freezed,}) {
  return _then(_CanvaDesign(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,editUrl: null == editUrl ? _self.editUrl : editUrl // ignore: cast_nullable_to_non_nullable
as String,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
