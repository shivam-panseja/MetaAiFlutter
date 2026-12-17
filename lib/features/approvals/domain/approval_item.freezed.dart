// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'approval_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApprovalItem {

 String get id; String get actionType; String get title; String get summary; String? get editableCaption; String get aiRationale; ApprovalStatus get status; DateTime get createdAt;
/// Create a copy of ApprovalItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApprovalItemCopyWith<ApprovalItem> get copyWith => _$ApprovalItemCopyWithImpl<ApprovalItem>(this as ApprovalItem, _$identity);

  /// Serializes this ApprovalItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApprovalItem&&(identical(other.id, id) || other.id == id)&&(identical(other.actionType, actionType) || other.actionType == actionType)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.editableCaption, editableCaption) || other.editableCaption == editableCaption)&&(identical(other.aiRationale, aiRationale) || other.aiRationale == aiRationale)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,actionType,title,summary,editableCaption,aiRationale,status,createdAt);

@override
String toString() {
  return 'ApprovalItem(id: $id, actionType: $actionType, title: $title, summary: $summary, editableCaption: $editableCaption, aiRationale: $aiRationale, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ApprovalItemCopyWith<$Res>  {
  factory $ApprovalItemCopyWith(ApprovalItem value, $Res Function(ApprovalItem) _then) = _$ApprovalItemCopyWithImpl;
@useResult
$Res call({
 String id, String actionType, String title, String summary, String? editableCaption, String aiRationale, ApprovalStatus status, DateTime createdAt
});




}
/// @nodoc
class _$ApprovalItemCopyWithImpl<$Res>
    implements $ApprovalItemCopyWith<$Res> {
  _$ApprovalItemCopyWithImpl(this._self, this._then);

  final ApprovalItem _self;
  final $Res Function(ApprovalItem) _then;

/// Create a copy of ApprovalItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? actionType = null,Object? title = null,Object? summary = null,Object? editableCaption = freezed,Object? aiRationale = null,Object? status = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,actionType: null == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,editableCaption: freezed == editableCaption ? _self.editableCaption : editableCaption // ignore: cast_nullable_to_non_nullable
as String?,aiRationale: null == aiRationale ? _self.aiRationale : aiRationale // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApprovalStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ApprovalItem].
extension ApprovalItemPatterns on ApprovalItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApprovalItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApprovalItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApprovalItem value)  $default,){
final _that = this;
switch (_that) {
case _ApprovalItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApprovalItem value)?  $default,){
final _that = this;
switch (_that) {
case _ApprovalItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String actionType,  String title,  String summary,  String? editableCaption,  String aiRationale,  ApprovalStatus status,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApprovalItem() when $default != null:
return $default(_that.id,_that.actionType,_that.title,_that.summary,_that.editableCaption,_that.aiRationale,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String actionType,  String title,  String summary,  String? editableCaption,  String aiRationale,  ApprovalStatus status,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _ApprovalItem():
return $default(_that.id,_that.actionType,_that.title,_that.summary,_that.editableCaption,_that.aiRationale,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String actionType,  String title,  String summary,  String? editableCaption,  String aiRationale,  ApprovalStatus status,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ApprovalItem() when $default != null:
return $default(_that.id,_that.actionType,_that.title,_that.summary,_that.editableCaption,_that.aiRationale,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApprovalItem implements ApprovalItem {
  const _ApprovalItem({required this.id, required this.actionType, required this.title, required this.summary, this.editableCaption, required this.aiRationale, required this.status, required this.createdAt});
  factory _ApprovalItem.fromJson(Map<String, dynamic> json) => _$ApprovalItemFromJson(json);

@override final  String id;
@override final  String actionType;
@override final  String title;
@override final  String summary;
@override final  String? editableCaption;
@override final  String aiRationale;
@override final  ApprovalStatus status;
@override final  DateTime createdAt;

/// Create a copy of ApprovalItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApprovalItemCopyWith<_ApprovalItem> get copyWith => __$ApprovalItemCopyWithImpl<_ApprovalItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApprovalItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApprovalItem&&(identical(other.id, id) || other.id == id)&&(identical(other.actionType, actionType) || other.actionType == actionType)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.editableCaption, editableCaption) || other.editableCaption == editableCaption)&&(identical(other.aiRationale, aiRationale) || other.aiRationale == aiRationale)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,actionType,title,summary,editableCaption,aiRationale,status,createdAt);

@override
String toString() {
  return 'ApprovalItem(id: $id, actionType: $actionType, title: $title, summary: $summary, editableCaption: $editableCaption, aiRationale: $aiRationale, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ApprovalItemCopyWith<$Res> implements $ApprovalItemCopyWith<$Res> {
  factory _$ApprovalItemCopyWith(_ApprovalItem value, $Res Function(_ApprovalItem) _then) = __$ApprovalItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String actionType, String title, String summary, String? editableCaption, String aiRationale, ApprovalStatus status, DateTime createdAt
});




}
/// @nodoc
class __$ApprovalItemCopyWithImpl<$Res>
    implements _$ApprovalItemCopyWith<$Res> {
  __$ApprovalItemCopyWithImpl(this._self, this._then);

  final _ApprovalItem _self;
  final $Res Function(_ApprovalItem) _then;

/// Create a copy of ApprovalItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? actionType = null,Object? title = null,Object? summary = null,Object? editableCaption = freezed,Object? aiRationale = null,Object? status = null,Object? createdAt = null,}) {
  return _then(_ApprovalItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,actionType: null == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,editableCaption: freezed == editableCaption ? _self.editableCaption : editableCaption // ignore: cast_nullable_to_non_nullable
as String?,aiRationale: null == aiRationale ? _self.aiRationale : aiRationale // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApprovalStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
