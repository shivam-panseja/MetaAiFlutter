// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppNotification {

 String get id; NotificationType get type; String get title; String get body; bool get read; DateTime get createdAt; String? get targetRoute;
/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppNotificationCopyWith<AppNotification> get copyWith => _$AppNotificationCopyWithImpl<AppNotification>(this as AppNotification, _$identity);

  /// Serializes this AppNotification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.read, read) || other.read == read)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.targetRoute, targetRoute) || other.targetRoute == targetRoute));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,title,body,read,createdAt,targetRoute);

@override
String toString() {
  return 'AppNotification(id: $id, type: $type, title: $title, body: $body, read: $read, createdAt: $createdAt, targetRoute: $targetRoute)';
}


}

/// @nodoc
abstract mixin class $AppNotificationCopyWith<$Res>  {
  factory $AppNotificationCopyWith(AppNotification value, $Res Function(AppNotification) _then) = _$AppNotificationCopyWithImpl;
@useResult
$Res call({
 String id, NotificationType type, String title, String body, bool read, DateTime createdAt, String? targetRoute
});




}
/// @nodoc
class _$AppNotificationCopyWithImpl<$Res>
    implements $AppNotificationCopyWith<$Res> {
  _$AppNotificationCopyWithImpl(this._self, this._then);

  final AppNotification _self;
  final $Res Function(AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,Object? body = null,Object? read = null,Object? createdAt = null,Object? targetRoute = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,targetRoute: freezed == targetRoute ? _self.targetRoute : targetRoute // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppNotification].
extension AppNotificationPatterns on AppNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppNotification value)  $default,){
final _that = this;
switch (_that) {
case _AppNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppNotification value)?  $default,){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  NotificationType type,  String title,  String body,  bool read,  DateTime createdAt,  String? targetRoute)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.body,_that.read,_that.createdAt,_that.targetRoute);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  NotificationType type,  String title,  String body,  bool read,  DateTime createdAt,  String? targetRoute)  $default,) {final _that = this;
switch (_that) {
case _AppNotification():
return $default(_that.id,_that.type,_that.title,_that.body,_that.read,_that.createdAt,_that.targetRoute);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  NotificationType type,  String title,  String body,  bool read,  DateTime createdAt,  String? targetRoute)?  $default,) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.body,_that.read,_that.createdAt,_that.targetRoute);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppNotification implements AppNotification {
  const _AppNotification({required this.id, required this.type, required this.title, required this.body, required this.read, required this.createdAt, this.targetRoute});
  factory _AppNotification.fromJson(Map<String, dynamic> json) => _$AppNotificationFromJson(json);

@override final  String id;
@override final  NotificationType type;
@override final  String title;
@override final  String body;
@override final  bool read;
@override final  DateTime createdAt;
@override final  String? targetRoute;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppNotificationCopyWith<_AppNotification> get copyWith => __$AppNotificationCopyWithImpl<_AppNotification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppNotificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.read, read) || other.read == read)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.targetRoute, targetRoute) || other.targetRoute == targetRoute));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,title,body,read,createdAt,targetRoute);

@override
String toString() {
  return 'AppNotification(id: $id, type: $type, title: $title, body: $body, read: $read, createdAt: $createdAt, targetRoute: $targetRoute)';
}


}

/// @nodoc
abstract mixin class _$AppNotificationCopyWith<$Res> implements $AppNotificationCopyWith<$Res> {
  factory _$AppNotificationCopyWith(_AppNotification value, $Res Function(_AppNotification) _then) = __$AppNotificationCopyWithImpl;
@override @useResult
$Res call({
 String id, NotificationType type, String title, String body, bool read, DateTime createdAt, String? targetRoute
});




}
/// @nodoc
class __$AppNotificationCopyWithImpl<$Res>
    implements _$AppNotificationCopyWith<$Res> {
  __$AppNotificationCopyWithImpl(this._self, this._then);

  final _AppNotification _self;
  final $Res Function(_AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,Object? body = null,Object? read = null,Object? createdAt = null,Object? targetRoute = freezed,}) {
  return _then(_AppNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,targetRoute: freezed == targetRoute ? _self.targetRoute : targetRoute // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$NotificationPreferences {

 bool get researchCompleted; bool get newTrends; bool get aiRecommendations; bool get campaignUpdates; bool get pendingApprovals; bool get instagramConnectionIssues; bool get scheduledContentReminders;
/// Create a copy of NotificationPreferences
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationPreferencesCopyWith<NotificationPreferences> get copyWith => _$NotificationPreferencesCopyWithImpl<NotificationPreferences>(this as NotificationPreferences, _$identity);

  /// Serializes this NotificationPreferences to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationPreferences&&(identical(other.researchCompleted, researchCompleted) || other.researchCompleted == researchCompleted)&&(identical(other.newTrends, newTrends) || other.newTrends == newTrends)&&(identical(other.aiRecommendations, aiRecommendations) || other.aiRecommendations == aiRecommendations)&&(identical(other.campaignUpdates, campaignUpdates) || other.campaignUpdates == campaignUpdates)&&(identical(other.pendingApprovals, pendingApprovals) || other.pendingApprovals == pendingApprovals)&&(identical(other.instagramConnectionIssues, instagramConnectionIssues) || other.instagramConnectionIssues == instagramConnectionIssues)&&(identical(other.scheduledContentReminders, scheduledContentReminders) || other.scheduledContentReminders == scheduledContentReminders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,researchCompleted,newTrends,aiRecommendations,campaignUpdates,pendingApprovals,instagramConnectionIssues,scheduledContentReminders);

@override
String toString() {
  return 'NotificationPreferences(researchCompleted: $researchCompleted, newTrends: $newTrends, aiRecommendations: $aiRecommendations, campaignUpdates: $campaignUpdates, pendingApprovals: $pendingApprovals, instagramConnectionIssues: $instagramConnectionIssues, scheduledContentReminders: $scheduledContentReminders)';
}


}

/// @nodoc
abstract mixin class $NotificationPreferencesCopyWith<$Res>  {
  factory $NotificationPreferencesCopyWith(NotificationPreferences value, $Res Function(NotificationPreferences) _then) = _$NotificationPreferencesCopyWithImpl;
@useResult
$Res call({
 bool researchCompleted, bool newTrends, bool aiRecommendations, bool campaignUpdates, bool pendingApprovals, bool instagramConnectionIssues, bool scheduledContentReminders
});




}
/// @nodoc
class _$NotificationPreferencesCopyWithImpl<$Res>
    implements $NotificationPreferencesCopyWith<$Res> {
  _$NotificationPreferencesCopyWithImpl(this._self, this._then);

  final NotificationPreferences _self;
  final $Res Function(NotificationPreferences) _then;

/// Create a copy of NotificationPreferences
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? researchCompleted = null,Object? newTrends = null,Object? aiRecommendations = null,Object? campaignUpdates = null,Object? pendingApprovals = null,Object? instagramConnectionIssues = null,Object? scheduledContentReminders = null,}) {
  return _then(_self.copyWith(
researchCompleted: null == researchCompleted ? _self.researchCompleted : researchCompleted // ignore: cast_nullable_to_non_nullable
as bool,newTrends: null == newTrends ? _self.newTrends : newTrends // ignore: cast_nullable_to_non_nullable
as bool,aiRecommendations: null == aiRecommendations ? _self.aiRecommendations : aiRecommendations // ignore: cast_nullable_to_non_nullable
as bool,campaignUpdates: null == campaignUpdates ? _self.campaignUpdates : campaignUpdates // ignore: cast_nullable_to_non_nullable
as bool,pendingApprovals: null == pendingApprovals ? _self.pendingApprovals : pendingApprovals // ignore: cast_nullable_to_non_nullable
as bool,instagramConnectionIssues: null == instagramConnectionIssues ? _self.instagramConnectionIssues : instagramConnectionIssues // ignore: cast_nullable_to_non_nullable
as bool,scheduledContentReminders: null == scheduledContentReminders ? _self.scheduledContentReminders : scheduledContentReminders // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationPreferences].
extension NotificationPreferencesPatterns on NotificationPreferences {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationPreferences value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationPreferences() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationPreferences value)  $default,){
final _that = this;
switch (_that) {
case _NotificationPreferences():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationPreferences value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationPreferences() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool researchCompleted,  bool newTrends,  bool aiRecommendations,  bool campaignUpdates,  bool pendingApprovals,  bool instagramConnectionIssues,  bool scheduledContentReminders)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationPreferences() when $default != null:
return $default(_that.researchCompleted,_that.newTrends,_that.aiRecommendations,_that.campaignUpdates,_that.pendingApprovals,_that.instagramConnectionIssues,_that.scheduledContentReminders);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool researchCompleted,  bool newTrends,  bool aiRecommendations,  bool campaignUpdates,  bool pendingApprovals,  bool instagramConnectionIssues,  bool scheduledContentReminders)  $default,) {final _that = this;
switch (_that) {
case _NotificationPreferences():
return $default(_that.researchCompleted,_that.newTrends,_that.aiRecommendations,_that.campaignUpdates,_that.pendingApprovals,_that.instagramConnectionIssues,_that.scheduledContentReminders);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool researchCompleted,  bool newTrends,  bool aiRecommendations,  bool campaignUpdates,  bool pendingApprovals,  bool instagramConnectionIssues,  bool scheduledContentReminders)?  $default,) {final _that = this;
switch (_that) {
case _NotificationPreferences() when $default != null:
return $default(_that.researchCompleted,_that.newTrends,_that.aiRecommendations,_that.campaignUpdates,_that.pendingApprovals,_that.instagramConnectionIssues,_that.scheduledContentReminders);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationPreferences implements NotificationPreferences {
  const _NotificationPreferences({this.researchCompleted = true, this.newTrends = true, this.aiRecommendations = true, this.campaignUpdates = true, this.pendingApprovals = true, this.instagramConnectionIssues = true, this.scheduledContentReminders = true});
  factory _NotificationPreferences.fromJson(Map<String, dynamic> json) => _$NotificationPreferencesFromJson(json);

@override@JsonKey() final  bool researchCompleted;
@override@JsonKey() final  bool newTrends;
@override@JsonKey() final  bool aiRecommendations;
@override@JsonKey() final  bool campaignUpdates;
@override@JsonKey() final  bool pendingApprovals;
@override@JsonKey() final  bool instagramConnectionIssues;
@override@JsonKey() final  bool scheduledContentReminders;

/// Create a copy of NotificationPreferences
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationPreferencesCopyWith<_NotificationPreferences> get copyWith => __$NotificationPreferencesCopyWithImpl<_NotificationPreferences>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationPreferencesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationPreferences&&(identical(other.researchCompleted, researchCompleted) || other.researchCompleted == researchCompleted)&&(identical(other.newTrends, newTrends) || other.newTrends == newTrends)&&(identical(other.aiRecommendations, aiRecommendations) || other.aiRecommendations == aiRecommendations)&&(identical(other.campaignUpdates, campaignUpdates) || other.campaignUpdates == campaignUpdates)&&(identical(other.pendingApprovals, pendingApprovals) || other.pendingApprovals == pendingApprovals)&&(identical(other.instagramConnectionIssues, instagramConnectionIssues) || other.instagramConnectionIssues == instagramConnectionIssues)&&(identical(other.scheduledContentReminders, scheduledContentReminders) || other.scheduledContentReminders == scheduledContentReminders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,researchCompleted,newTrends,aiRecommendations,campaignUpdates,pendingApprovals,instagramConnectionIssues,scheduledContentReminders);

@override
String toString() {
  return 'NotificationPreferences(researchCompleted: $researchCompleted, newTrends: $newTrends, aiRecommendations: $aiRecommendations, campaignUpdates: $campaignUpdates, pendingApprovals: $pendingApprovals, instagramConnectionIssues: $instagramConnectionIssues, scheduledContentReminders: $scheduledContentReminders)';
}


}

/// @nodoc
abstract mixin class _$NotificationPreferencesCopyWith<$Res> implements $NotificationPreferencesCopyWith<$Res> {
  factory _$NotificationPreferencesCopyWith(_NotificationPreferences value, $Res Function(_NotificationPreferences) _then) = __$NotificationPreferencesCopyWithImpl;
@override @useResult
$Res call({
 bool researchCompleted, bool newTrends, bool aiRecommendations, bool campaignUpdates, bool pendingApprovals, bool instagramConnectionIssues, bool scheduledContentReminders
});




}
/// @nodoc
class __$NotificationPreferencesCopyWithImpl<$Res>
    implements _$NotificationPreferencesCopyWith<$Res> {
  __$NotificationPreferencesCopyWithImpl(this._self, this._then);

  final _NotificationPreferences _self;
  final $Res Function(_NotificationPreferences) _then;

/// Create a copy of NotificationPreferences
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? researchCompleted = null,Object? newTrends = null,Object? aiRecommendations = null,Object? campaignUpdates = null,Object? pendingApprovals = null,Object? instagramConnectionIssues = null,Object? scheduledContentReminders = null,}) {
  return _then(_NotificationPreferences(
researchCompleted: null == researchCompleted ? _self.researchCompleted : researchCompleted // ignore: cast_nullable_to_non_nullable
as bool,newTrends: null == newTrends ? _self.newTrends : newTrends // ignore: cast_nullable_to_non_nullable
as bool,aiRecommendations: null == aiRecommendations ? _self.aiRecommendations : aiRecommendations // ignore: cast_nullable_to_non_nullable
as bool,campaignUpdates: null == campaignUpdates ? _self.campaignUpdates : campaignUpdates // ignore: cast_nullable_to_non_nullable
as bool,pendingApprovals: null == pendingApprovals ? _self.pendingApprovals : pendingApprovals // ignore: cast_nullable_to_non_nullable
as bool,instagramConnectionIssues: null == instagramConnectionIssues ? _self.instagramConnectionIssues : instagramConnectionIssues // ignore: cast_nullable_to_non_nullable
as bool,scheduledContentReminders: null == scheduledContentReminders ? _self.scheduledContentReminders : scheduledContentReminders // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
