// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'research_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudienceResearchReport {

 String get id; List<String> get interests; List<AudienceSegment> get segments; List<String> get contentOpportunities; List<String> get collaborationOpportunities; String? get insightsSummary; DateTime get generatedAt;
/// Create a copy of AudienceResearchReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudienceResearchReportCopyWith<AudienceResearchReport> get copyWith => _$AudienceResearchReportCopyWithImpl<AudienceResearchReport>(this as AudienceResearchReport, _$identity);

  /// Serializes this AudienceResearchReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudienceResearchReport&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.interests, interests)&&const DeepCollectionEquality().equals(other.segments, segments)&&const DeepCollectionEquality().equals(other.contentOpportunities, contentOpportunities)&&const DeepCollectionEquality().equals(other.collaborationOpportunities, collaborationOpportunities)&&(identical(other.insightsSummary, insightsSummary) || other.insightsSummary == insightsSummary)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(interests),const DeepCollectionEquality().hash(segments),const DeepCollectionEquality().hash(contentOpportunities),const DeepCollectionEquality().hash(collaborationOpportunities),insightsSummary,generatedAt);

@override
String toString() {
  return 'AudienceResearchReport(id: $id, interests: $interests, segments: $segments, contentOpportunities: $contentOpportunities, collaborationOpportunities: $collaborationOpportunities, insightsSummary: $insightsSummary, generatedAt: $generatedAt)';
}


}

/// @nodoc
abstract mixin class $AudienceResearchReportCopyWith<$Res>  {
  factory $AudienceResearchReportCopyWith(AudienceResearchReport value, $Res Function(AudienceResearchReport) _then) = _$AudienceResearchReportCopyWithImpl;
@useResult
$Res call({
 String id, List<String> interests, List<AudienceSegment> segments, List<String> contentOpportunities, List<String> collaborationOpportunities, String? insightsSummary, DateTime generatedAt
});




}
/// @nodoc
class _$AudienceResearchReportCopyWithImpl<$Res>
    implements $AudienceResearchReportCopyWith<$Res> {
  _$AudienceResearchReportCopyWithImpl(this._self, this._then);

  final AudienceResearchReport _self;
  final $Res Function(AudienceResearchReport) _then;

/// Create a copy of AudienceResearchReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? interests = null,Object? segments = null,Object? contentOpportunities = null,Object? collaborationOpportunities = null,Object? insightsSummary = freezed,Object? generatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self.interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,segments: null == segments ? _self.segments : segments // ignore: cast_nullable_to_non_nullable
as List<AudienceSegment>,contentOpportunities: null == contentOpportunities ? _self.contentOpportunities : contentOpportunities // ignore: cast_nullable_to_non_nullable
as List<String>,collaborationOpportunities: null == collaborationOpportunities ? _self.collaborationOpportunities : collaborationOpportunities // ignore: cast_nullable_to_non_nullable
as List<String>,insightsSummary: freezed == insightsSummary ? _self.insightsSummary : insightsSummary // ignore: cast_nullable_to_non_nullable
as String?,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AudienceResearchReport].
extension AudienceResearchReportPatterns on AudienceResearchReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudienceResearchReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudienceResearchReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudienceResearchReport value)  $default,){
final _that = this;
switch (_that) {
case _AudienceResearchReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudienceResearchReport value)?  $default,){
final _that = this;
switch (_that) {
case _AudienceResearchReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<String> interests,  List<AudienceSegment> segments,  List<String> contentOpportunities,  List<String> collaborationOpportunities,  String? insightsSummary,  DateTime generatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudienceResearchReport() when $default != null:
return $default(_that.id,_that.interests,_that.segments,_that.contentOpportunities,_that.collaborationOpportunities,_that.insightsSummary,_that.generatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<String> interests,  List<AudienceSegment> segments,  List<String> contentOpportunities,  List<String> collaborationOpportunities,  String? insightsSummary,  DateTime generatedAt)  $default,) {final _that = this;
switch (_that) {
case _AudienceResearchReport():
return $default(_that.id,_that.interests,_that.segments,_that.contentOpportunities,_that.collaborationOpportunities,_that.insightsSummary,_that.generatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<String> interests,  List<AudienceSegment> segments,  List<String> contentOpportunities,  List<String> collaborationOpportunities,  String? insightsSummary,  DateTime generatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AudienceResearchReport() when $default != null:
return $default(_that.id,_that.interests,_that.segments,_that.contentOpportunities,_that.collaborationOpportunities,_that.insightsSummary,_that.generatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudienceResearchReport implements AudienceResearchReport {
  const _AudienceResearchReport({required this.id, final  List<String> interests = const <String>[], final  List<AudienceSegment> segments = const <AudienceSegment>[], final  List<String> contentOpportunities = const <String>[], final  List<String> collaborationOpportunities = const <String>[], this.insightsSummary, required this.generatedAt}): _interests = interests,_segments = segments,_contentOpportunities = contentOpportunities,_collaborationOpportunities = collaborationOpportunities;
  factory _AudienceResearchReport.fromJson(Map<String, dynamic> json) => _$AudienceResearchReportFromJson(json);

@override final  String id;
 final  List<String> _interests;
@override@JsonKey() List<String> get interests {
  if (_interests is EqualUnmodifiableListView) return _interests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interests);
}

 final  List<AudienceSegment> _segments;
@override@JsonKey() List<AudienceSegment> get segments {
  if (_segments is EqualUnmodifiableListView) return _segments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_segments);
}

 final  List<String> _contentOpportunities;
@override@JsonKey() List<String> get contentOpportunities {
  if (_contentOpportunities is EqualUnmodifiableListView) return _contentOpportunities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contentOpportunities);
}

 final  List<String> _collaborationOpportunities;
@override@JsonKey() List<String> get collaborationOpportunities {
  if (_collaborationOpportunities is EqualUnmodifiableListView) return _collaborationOpportunities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_collaborationOpportunities);
}

@override final  String? insightsSummary;
@override final  DateTime generatedAt;

/// Create a copy of AudienceResearchReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudienceResearchReportCopyWith<_AudienceResearchReport> get copyWith => __$AudienceResearchReportCopyWithImpl<_AudienceResearchReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudienceResearchReportToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudienceResearchReport&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._interests, _interests)&&const DeepCollectionEquality().equals(other._segments, _segments)&&const DeepCollectionEquality().equals(other._contentOpportunities, _contentOpportunities)&&const DeepCollectionEquality().equals(other._collaborationOpportunities, _collaborationOpportunities)&&(identical(other.insightsSummary, insightsSummary) || other.insightsSummary == insightsSummary)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_interests),const DeepCollectionEquality().hash(_segments),const DeepCollectionEquality().hash(_contentOpportunities),const DeepCollectionEquality().hash(_collaborationOpportunities),insightsSummary,generatedAt);

@override
String toString() {
  return 'AudienceResearchReport(id: $id, interests: $interests, segments: $segments, contentOpportunities: $contentOpportunities, collaborationOpportunities: $collaborationOpportunities, insightsSummary: $insightsSummary, generatedAt: $generatedAt)';
}


}

/// @nodoc
abstract mixin class _$AudienceResearchReportCopyWith<$Res> implements $AudienceResearchReportCopyWith<$Res> {
  factory _$AudienceResearchReportCopyWith(_AudienceResearchReport value, $Res Function(_AudienceResearchReport) _then) = __$AudienceResearchReportCopyWithImpl;
@override @useResult
$Res call({
 String id, List<String> interests, List<AudienceSegment> segments, List<String> contentOpportunities, List<String> collaborationOpportunities, String? insightsSummary, DateTime generatedAt
});




}
/// @nodoc
class __$AudienceResearchReportCopyWithImpl<$Res>
    implements _$AudienceResearchReportCopyWith<$Res> {
  __$AudienceResearchReportCopyWithImpl(this._self, this._then);

  final _AudienceResearchReport _self;
  final $Res Function(_AudienceResearchReport) _then;

/// Create a copy of AudienceResearchReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? interests = null,Object? segments = null,Object? contentOpportunities = null,Object? collaborationOpportunities = null,Object? insightsSummary = freezed,Object? generatedAt = null,}) {
  return _then(_AudienceResearchReport(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self._interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,segments: null == segments ? _self._segments : segments // ignore: cast_nullable_to_non_nullable
as List<AudienceSegment>,contentOpportunities: null == contentOpportunities ? _self._contentOpportunities : contentOpportunities // ignore: cast_nullable_to_non_nullable
as List<String>,collaborationOpportunities: null == collaborationOpportunities ? _self._collaborationOpportunities : collaborationOpportunities // ignore: cast_nullable_to_non_nullable
as List<String>,insightsSummary: freezed == insightsSummary ? _self.insightsSummary : insightsSummary // ignore: cast_nullable_to_non_nullable
as String?,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$AudienceSegment {

 String get name; String get description; List<String> get sharedNiches;
/// Create a copy of AudienceSegment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudienceSegmentCopyWith<AudienceSegment> get copyWith => _$AudienceSegmentCopyWithImpl<AudienceSegment>(this as AudienceSegment, _$identity);

  /// Serializes this AudienceSegment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudienceSegment&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.sharedNiches, sharedNiches));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,const DeepCollectionEquality().hash(sharedNiches));

@override
String toString() {
  return 'AudienceSegment(name: $name, description: $description, sharedNiches: $sharedNiches)';
}


}

/// @nodoc
abstract mixin class $AudienceSegmentCopyWith<$Res>  {
  factory $AudienceSegmentCopyWith(AudienceSegment value, $Res Function(AudienceSegment) _then) = _$AudienceSegmentCopyWithImpl;
@useResult
$Res call({
 String name, String description, List<String> sharedNiches
});




}
/// @nodoc
class _$AudienceSegmentCopyWithImpl<$Res>
    implements $AudienceSegmentCopyWith<$Res> {
  _$AudienceSegmentCopyWithImpl(this._self, this._then);

  final AudienceSegment _self;
  final $Res Function(AudienceSegment) _then;

/// Create a copy of AudienceSegment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? sharedNiches = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sharedNiches: null == sharedNiches ? _self.sharedNiches : sharedNiches // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AudienceSegment].
extension AudienceSegmentPatterns on AudienceSegment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudienceSegment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudienceSegment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudienceSegment value)  $default,){
final _that = this;
switch (_that) {
case _AudienceSegment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudienceSegment value)?  $default,){
final _that = this;
switch (_that) {
case _AudienceSegment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  List<String> sharedNiches)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudienceSegment() when $default != null:
return $default(_that.name,_that.description,_that.sharedNiches);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  List<String> sharedNiches)  $default,) {final _that = this;
switch (_that) {
case _AudienceSegment():
return $default(_that.name,_that.description,_that.sharedNiches);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  List<String> sharedNiches)?  $default,) {final _that = this;
switch (_that) {
case _AudienceSegment() when $default != null:
return $default(_that.name,_that.description,_that.sharedNiches);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudienceSegment implements AudienceSegment {
  const _AudienceSegment({required this.name, required this.description, final  List<String> sharedNiches = const <String>[]}): _sharedNiches = sharedNiches;
  factory _AudienceSegment.fromJson(Map<String, dynamic> json) => _$AudienceSegmentFromJson(json);

@override final  String name;
@override final  String description;
 final  List<String> _sharedNiches;
@override@JsonKey() List<String> get sharedNiches {
  if (_sharedNiches is EqualUnmodifiableListView) return _sharedNiches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sharedNiches);
}


/// Create a copy of AudienceSegment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudienceSegmentCopyWith<_AudienceSegment> get copyWith => __$AudienceSegmentCopyWithImpl<_AudienceSegment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudienceSegmentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudienceSegment&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._sharedNiches, _sharedNiches));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,const DeepCollectionEquality().hash(_sharedNiches));

@override
String toString() {
  return 'AudienceSegment(name: $name, description: $description, sharedNiches: $sharedNiches)';
}


}

/// @nodoc
abstract mixin class _$AudienceSegmentCopyWith<$Res> implements $AudienceSegmentCopyWith<$Res> {
  factory _$AudienceSegmentCopyWith(_AudienceSegment value, $Res Function(_AudienceSegment) _then) = __$AudienceSegmentCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, List<String> sharedNiches
});




}
/// @nodoc
class __$AudienceSegmentCopyWithImpl<$Res>
    implements _$AudienceSegmentCopyWith<$Res> {
  __$AudienceSegmentCopyWithImpl(this._self, this._then);

  final _AudienceSegment _self;
  final $Res Function(_AudienceSegment) _then;

/// Create a copy of AudienceSegment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? sharedNiches = null,}) {
  return _then(_AudienceSegment(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sharedNiches: null == sharedNiches ? _self._sharedNiches : sharedNiches // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$CompetitorProfile {

 String get id; String get username; String? get displayName; int? get publicFollowersCount; double? get publicEngagementRate; List<String> get contentPatterns; List<String> get contentGaps; DateTime? get lastAnalyzedAt;
/// Create a copy of CompetitorProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompetitorProfileCopyWith<CompetitorProfile> get copyWith => _$CompetitorProfileCopyWithImpl<CompetitorProfile>(this as CompetitorProfile, _$identity);

  /// Serializes this CompetitorProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompetitorProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.publicFollowersCount, publicFollowersCount) || other.publicFollowersCount == publicFollowersCount)&&(identical(other.publicEngagementRate, publicEngagementRate) || other.publicEngagementRate == publicEngagementRate)&&const DeepCollectionEquality().equals(other.contentPatterns, contentPatterns)&&const DeepCollectionEquality().equals(other.contentGaps, contentGaps)&&(identical(other.lastAnalyzedAt, lastAnalyzedAt) || other.lastAnalyzedAt == lastAnalyzedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,displayName,publicFollowersCount,publicEngagementRate,const DeepCollectionEquality().hash(contentPatterns),const DeepCollectionEquality().hash(contentGaps),lastAnalyzedAt);

@override
String toString() {
  return 'CompetitorProfile(id: $id, username: $username, displayName: $displayName, publicFollowersCount: $publicFollowersCount, publicEngagementRate: $publicEngagementRate, contentPatterns: $contentPatterns, contentGaps: $contentGaps, lastAnalyzedAt: $lastAnalyzedAt)';
}


}

/// @nodoc
abstract mixin class $CompetitorProfileCopyWith<$Res>  {
  factory $CompetitorProfileCopyWith(CompetitorProfile value, $Res Function(CompetitorProfile) _then) = _$CompetitorProfileCopyWithImpl;
@useResult
$Res call({
 String id, String username, String? displayName, int? publicFollowersCount, double? publicEngagementRate, List<String> contentPatterns, List<String> contentGaps, DateTime? lastAnalyzedAt
});




}
/// @nodoc
class _$CompetitorProfileCopyWithImpl<$Res>
    implements $CompetitorProfileCopyWith<$Res> {
  _$CompetitorProfileCopyWithImpl(this._self, this._then);

  final CompetitorProfile _self;
  final $Res Function(CompetitorProfile) _then;

/// Create a copy of CompetitorProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? displayName = freezed,Object? publicFollowersCount = freezed,Object? publicEngagementRate = freezed,Object? contentPatterns = null,Object? contentGaps = null,Object? lastAnalyzedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,publicFollowersCount: freezed == publicFollowersCount ? _self.publicFollowersCount : publicFollowersCount // ignore: cast_nullable_to_non_nullable
as int?,publicEngagementRate: freezed == publicEngagementRate ? _self.publicEngagementRate : publicEngagementRate // ignore: cast_nullable_to_non_nullable
as double?,contentPatterns: null == contentPatterns ? _self.contentPatterns : contentPatterns // ignore: cast_nullable_to_non_nullable
as List<String>,contentGaps: null == contentGaps ? _self.contentGaps : contentGaps // ignore: cast_nullable_to_non_nullable
as List<String>,lastAnalyzedAt: freezed == lastAnalyzedAt ? _self.lastAnalyzedAt : lastAnalyzedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CompetitorProfile].
extension CompetitorProfilePatterns on CompetitorProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompetitorProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompetitorProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompetitorProfile value)  $default,){
final _that = this;
switch (_that) {
case _CompetitorProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompetitorProfile value)?  $default,){
final _that = this;
switch (_that) {
case _CompetitorProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username,  String? displayName,  int? publicFollowersCount,  double? publicEngagementRate,  List<String> contentPatterns,  List<String> contentGaps,  DateTime? lastAnalyzedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompetitorProfile() when $default != null:
return $default(_that.id,_that.username,_that.displayName,_that.publicFollowersCount,_that.publicEngagementRate,_that.contentPatterns,_that.contentGaps,_that.lastAnalyzedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username,  String? displayName,  int? publicFollowersCount,  double? publicEngagementRate,  List<String> contentPatterns,  List<String> contentGaps,  DateTime? lastAnalyzedAt)  $default,) {final _that = this;
switch (_that) {
case _CompetitorProfile():
return $default(_that.id,_that.username,_that.displayName,_that.publicFollowersCount,_that.publicEngagementRate,_that.contentPatterns,_that.contentGaps,_that.lastAnalyzedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username,  String? displayName,  int? publicFollowersCount,  double? publicEngagementRate,  List<String> contentPatterns,  List<String> contentGaps,  DateTime? lastAnalyzedAt)?  $default,) {final _that = this;
switch (_that) {
case _CompetitorProfile() when $default != null:
return $default(_that.id,_that.username,_that.displayName,_that.publicFollowersCount,_that.publicEngagementRate,_that.contentPatterns,_that.contentGaps,_that.lastAnalyzedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CompetitorProfile implements CompetitorProfile {
  const _CompetitorProfile({required this.id, required this.username, this.displayName, this.publicFollowersCount, this.publicEngagementRate, final  List<String> contentPatterns = const <String>[], final  List<String> contentGaps = const <String>[], this.lastAnalyzedAt}): _contentPatterns = contentPatterns,_contentGaps = contentGaps;
  factory _CompetitorProfile.fromJson(Map<String, dynamic> json) => _$CompetitorProfileFromJson(json);

@override final  String id;
@override final  String username;
@override final  String? displayName;
@override final  int? publicFollowersCount;
@override final  double? publicEngagementRate;
 final  List<String> _contentPatterns;
@override@JsonKey() List<String> get contentPatterns {
  if (_contentPatterns is EqualUnmodifiableListView) return _contentPatterns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contentPatterns);
}

 final  List<String> _contentGaps;
@override@JsonKey() List<String> get contentGaps {
  if (_contentGaps is EqualUnmodifiableListView) return _contentGaps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contentGaps);
}

@override final  DateTime? lastAnalyzedAt;

/// Create a copy of CompetitorProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompetitorProfileCopyWith<_CompetitorProfile> get copyWith => __$CompetitorProfileCopyWithImpl<_CompetitorProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CompetitorProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompetitorProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.publicFollowersCount, publicFollowersCount) || other.publicFollowersCount == publicFollowersCount)&&(identical(other.publicEngagementRate, publicEngagementRate) || other.publicEngagementRate == publicEngagementRate)&&const DeepCollectionEquality().equals(other._contentPatterns, _contentPatterns)&&const DeepCollectionEquality().equals(other._contentGaps, _contentGaps)&&(identical(other.lastAnalyzedAt, lastAnalyzedAt) || other.lastAnalyzedAt == lastAnalyzedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,displayName,publicFollowersCount,publicEngagementRate,const DeepCollectionEquality().hash(_contentPatterns),const DeepCollectionEquality().hash(_contentGaps),lastAnalyzedAt);

@override
String toString() {
  return 'CompetitorProfile(id: $id, username: $username, displayName: $displayName, publicFollowersCount: $publicFollowersCount, publicEngagementRate: $publicEngagementRate, contentPatterns: $contentPatterns, contentGaps: $contentGaps, lastAnalyzedAt: $lastAnalyzedAt)';
}


}

/// @nodoc
abstract mixin class _$CompetitorProfileCopyWith<$Res> implements $CompetitorProfileCopyWith<$Res> {
  factory _$CompetitorProfileCopyWith(_CompetitorProfile value, $Res Function(_CompetitorProfile) _then) = __$CompetitorProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String username, String? displayName, int? publicFollowersCount, double? publicEngagementRate, List<String> contentPatterns, List<String> contentGaps, DateTime? lastAnalyzedAt
});




}
/// @nodoc
class __$CompetitorProfileCopyWithImpl<$Res>
    implements _$CompetitorProfileCopyWith<$Res> {
  __$CompetitorProfileCopyWithImpl(this._self, this._then);

  final _CompetitorProfile _self;
  final $Res Function(_CompetitorProfile) _then;

/// Create a copy of CompetitorProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? displayName = freezed,Object? publicFollowersCount = freezed,Object? publicEngagementRate = freezed,Object? contentPatterns = null,Object? contentGaps = null,Object? lastAnalyzedAt = freezed,}) {
  return _then(_CompetitorProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,publicFollowersCount: freezed == publicFollowersCount ? _self.publicFollowersCount : publicFollowersCount // ignore: cast_nullable_to_non_nullable
as int?,publicEngagementRate: freezed == publicEngagementRate ? _self.publicEngagementRate : publicEngagementRate // ignore: cast_nullable_to_non_nullable
as double?,contentPatterns: null == contentPatterns ? _self._contentPatterns : contentPatterns // ignore: cast_nullable_to_non_nullable
as List<String>,contentGaps: null == contentGaps ? _self._contentGaps : contentGaps // ignore: cast_nullable_to_non_nullable
as List<String>,lastAnalyzedAt: freezed == lastAnalyzedAt ? _self.lastAnalyzedAt : lastAnalyzedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$TrendItem {

 String get id; String get topic; String get format; List<String> get hashtags; String get relevanceExplanation; String get usageRecommendation; String get sourceName; String get sourceUrl; DateTime? get discoveredAt;
/// Create a copy of TrendItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrendItemCopyWith<TrendItem> get copyWith => _$TrendItemCopyWithImpl<TrendItem>(this as TrendItem, _$identity);

  /// Serializes this TrendItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrendItem&&(identical(other.id, id) || other.id == id)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.format, format) || other.format == format)&&const DeepCollectionEquality().equals(other.hashtags, hashtags)&&(identical(other.relevanceExplanation, relevanceExplanation) || other.relevanceExplanation == relevanceExplanation)&&(identical(other.usageRecommendation, usageRecommendation) || other.usageRecommendation == usageRecommendation)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.discoveredAt, discoveredAt) || other.discoveredAt == discoveredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,topic,format,const DeepCollectionEquality().hash(hashtags),relevanceExplanation,usageRecommendation,sourceName,sourceUrl,discoveredAt);

@override
String toString() {
  return 'TrendItem(id: $id, topic: $topic, format: $format, hashtags: $hashtags, relevanceExplanation: $relevanceExplanation, usageRecommendation: $usageRecommendation, sourceName: $sourceName, sourceUrl: $sourceUrl, discoveredAt: $discoveredAt)';
}


}

/// @nodoc
abstract mixin class $TrendItemCopyWith<$Res>  {
  factory $TrendItemCopyWith(TrendItem value, $Res Function(TrendItem) _then) = _$TrendItemCopyWithImpl;
@useResult
$Res call({
 String id, String topic, String format, List<String> hashtags, String relevanceExplanation, String usageRecommendation, String sourceName, String sourceUrl, DateTime? discoveredAt
});




}
/// @nodoc
class _$TrendItemCopyWithImpl<$Res>
    implements $TrendItemCopyWith<$Res> {
  _$TrendItemCopyWithImpl(this._self, this._then);

  final TrendItem _self;
  final $Res Function(TrendItem) _then;

/// Create a copy of TrendItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? topic = null,Object? format = null,Object? hashtags = null,Object? relevanceExplanation = null,Object? usageRecommendation = null,Object? sourceName = null,Object? sourceUrl = null,Object? discoveredAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,hashtags: null == hashtags ? _self.hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<String>,relevanceExplanation: null == relevanceExplanation ? _self.relevanceExplanation : relevanceExplanation // ignore: cast_nullable_to_non_nullable
as String,usageRecommendation: null == usageRecommendation ? _self.usageRecommendation : usageRecommendation // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,sourceUrl: null == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String,discoveredAt: freezed == discoveredAt ? _self.discoveredAt : discoveredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrendItem].
extension TrendItemPatterns on TrendItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrendItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrendItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrendItem value)  $default,){
final _that = this;
switch (_that) {
case _TrendItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrendItem value)?  $default,){
final _that = this;
switch (_that) {
case _TrendItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String topic,  String format,  List<String> hashtags,  String relevanceExplanation,  String usageRecommendation,  String sourceName,  String sourceUrl,  DateTime? discoveredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrendItem() when $default != null:
return $default(_that.id,_that.topic,_that.format,_that.hashtags,_that.relevanceExplanation,_that.usageRecommendation,_that.sourceName,_that.sourceUrl,_that.discoveredAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String topic,  String format,  List<String> hashtags,  String relevanceExplanation,  String usageRecommendation,  String sourceName,  String sourceUrl,  DateTime? discoveredAt)  $default,) {final _that = this;
switch (_that) {
case _TrendItem():
return $default(_that.id,_that.topic,_that.format,_that.hashtags,_that.relevanceExplanation,_that.usageRecommendation,_that.sourceName,_that.sourceUrl,_that.discoveredAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String topic,  String format,  List<String> hashtags,  String relevanceExplanation,  String usageRecommendation,  String sourceName,  String sourceUrl,  DateTime? discoveredAt)?  $default,) {final _that = this;
switch (_that) {
case _TrendItem() when $default != null:
return $default(_that.id,_that.topic,_that.format,_that.hashtags,_that.relevanceExplanation,_that.usageRecommendation,_that.sourceName,_that.sourceUrl,_that.discoveredAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrendItem implements TrendItem {
  const _TrendItem({required this.id, required this.topic, required this.format, final  List<String> hashtags = const <String>[], required this.relevanceExplanation, required this.usageRecommendation, required this.sourceName, required this.sourceUrl, this.discoveredAt}): _hashtags = hashtags;
  factory _TrendItem.fromJson(Map<String, dynamic> json) => _$TrendItemFromJson(json);

@override final  String id;
@override final  String topic;
@override final  String format;
 final  List<String> _hashtags;
@override@JsonKey() List<String> get hashtags {
  if (_hashtags is EqualUnmodifiableListView) return _hashtags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hashtags);
}

@override final  String relevanceExplanation;
@override final  String usageRecommendation;
@override final  String sourceName;
@override final  String sourceUrl;
@override final  DateTime? discoveredAt;

/// Create a copy of TrendItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrendItemCopyWith<_TrendItem> get copyWith => __$TrendItemCopyWithImpl<_TrendItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrendItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrendItem&&(identical(other.id, id) || other.id == id)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.format, format) || other.format == format)&&const DeepCollectionEquality().equals(other._hashtags, _hashtags)&&(identical(other.relevanceExplanation, relevanceExplanation) || other.relevanceExplanation == relevanceExplanation)&&(identical(other.usageRecommendation, usageRecommendation) || other.usageRecommendation == usageRecommendation)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.discoveredAt, discoveredAt) || other.discoveredAt == discoveredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,topic,format,const DeepCollectionEquality().hash(_hashtags),relevanceExplanation,usageRecommendation,sourceName,sourceUrl,discoveredAt);

@override
String toString() {
  return 'TrendItem(id: $id, topic: $topic, format: $format, hashtags: $hashtags, relevanceExplanation: $relevanceExplanation, usageRecommendation: $usageRecommendation, sourceName: $sourceName, sourceUrl: $sourceUrl, discoveredAt: $discoveredAt)';
}


}

/// @nodoc
abstract mixin class _$TrendItemCopyWith<$Res> implements $TrendItemCopyWith<$Res> {
  factory _$TrendItemCopyWith(_TrendItem value, $Res Function(_TrendItem) _then) = __$TrendItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String topic, String format, List<String> hashtags, String relevanceExplanation, String usageRecommendation, String sourceName, String sourceUrl, DateTime? discoveredAt
});




}
/// @nodoc
class __$TrendItemCopyWithImpl<$Res>
    implements _$TrendItemCopyWith<$Res> {
  __$TrendItemCopyWithImpl(this._self, this._then);

  final _TrendItem _self;
  final $Res Function(_TrendItem) _then;

/// Create a copy of TrendItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? topic = null,Object? format = null,Object? hashtags = null,Object? relevanceExplanation = null,Object? usageRecommendation = null,Object? sourceName = null,Object? sourceUrl = null,Object? discoveredAt = freezed,}) {
  return _then(_TrendItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,hashtags: null == hashtags ? _self._hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<String>,relevanceExplanation: null == relevanceExplanation ? _self.relevanceExplanation : relevanceExplanation // ignore: cast_nullable_to_non_nullable
as String,usageRecommendation: null == usageRecommendation ? _self.usageRecommendation : usageRecommendation // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,sourceUrl: null == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String,discoveredAt: freezed == discoveredAt ? _self.discoveredAt : discoveredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ContentStrategyRecommendation {

 String get id; String get topic; String get targetAudience; String get objective; String get suggestedFormat; String get captionIdea; String get suggestedCta; List<String> get hashtags; String get rationale; ContentCreationApproach get recommendedApproach; String get approachRationale; String get approvalStatus;
/// Create a copy of ContentStrategyRecommendation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentStrategyRecommendationCopyWith<ContentStrategyRecommendation> get copyWith => _$ContentStrategyRecommendationCopyWithImpl<ContentStrategyRecommendation>(this as ContentStrategyRecommendation, _$identity);

  /// Serializes this ContentStrategyRecommendation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentStrategyRecommendation&&(identical(other.id, id) || other.id == id)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.targetAudience, targetAudience) || other.targetAudience == targetAudience)&&(identical(other.objective, objective) || other.objective == objective)&&(identical(other.suggestedFormat, suggestedFormat) || other.suggestedFormat == suggestedFormat)&&(identical(other.captionIdea, captionIdea) || other.captionIdea == captionIdea)&&(identical(other.suggestedCta, suggestedCta) || other.suggestedCta == suggestedCta)&&const DeepCollectionEquality().equals(other.hashtags, hashtags)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.recommendedApproach, recommendedApproach) || other.recommendedApproach == recommendedApproach)&&(identical(other.approachRationale, approachRationale) || other.approachRationale == approachRationale)&&(identical(other.approvalStatus, approvalStatus) || other.approvalStatus == approvalStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,topic,targetAudience,objective,suggestedFormat,captionIdea,suggestedCta,const DeepCollectionEquality().hash(hashtags),rationale,recommendedApproach,approachRationale,approvalStatus);

@override
String toString() {
  return 'ContentStrategyRecommendation(id: $id, topic: $topic, targetAudience: $targetAudience, objective: $objective, suggestedFormat: $suggestedFormat, captionIdea: $captionIdea, suggestedCta: $suggestedCta, hashtags: $hashtags, rationale: $rationale, recommendedApproach: $recommendedApproach, approachRationale: $approachRationale, approvalStatus: $approvalStatus)';
}


}

/// @nodoc
abstract mixin class $ContentStrategyRecommendationCopyWith<$Res>  {
  factory $ContentStrategyRecommendationCopyWith(ContentStrategyRecommendation value, $Res Function(ContentStrategyRecommendation) _then) = _$ContentStrategyRecommendationCopyWithImpl;
@useResult
$Res call({
 String id, String topic, String targetAudience, String objective, String suggestedFormat, String captionIdea, String suggestedCta, List<String> hashtags, String rationale, ContentCreationApproach recommendedApproach, String approachRationale, String approvalStatus
});




}
/// @nodoc
class _$ContentStrategyRecommendationCopyWithImpl<$Res>
    implements $ContentStrategyRecommendationCopyWith<$Res> {
  _$ContentStrategyRecommendationCopyWithImpl(this._self, this._then);

  final ContentStrategyRecommendation _self;
  final $Res Function(ContentStrategyRecommendation) _then;

/// Create a copy of ContentStrategyRecommendation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? topic = null,Object? targetAudience = null,Object? objective = null,Object? suggestedFormat = null,Object? captionIdea = null,Object? suggestedCta = null,Object? hashtags = null,Object? rationale = null,Object? recommendedApproach = null,Object? approachRationale = null,Object? approvalStatus = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,targetAudience: null == targetAudience ? _self.targetAudience : targetAudience // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,suggestedFormat: null == suggestedFormat ? _self.suggestedFormat : suggestedFormat // ignore: cast_nullable_to_non_nullable
as String,captionIdea: null == captionIdea ? _self.captionIdea : captionIdea // ignore: cast_nullable_to_non_nullable
as String,suggestedCta: null == suggestedCta ? _self.suggestedCta : suggestedCta // ignore: cast_nullable_to_non_nullable
as String,hashtags: null == hashtags ? _self.hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<String>,rationale: null == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String,recommendedApproach: null == recommendedApproach ? _self.recommendedApproach : recommendedApproach // ignore: cast_nullable_to_non_nullable
as ContentCreationApproach,approachRationale: null == approachRationale ? _self.approachRationale : approachRationale // ignore: cast_nullable_to_non_nullable
as String,approvalStatus: null == approvalStatus ? _self.approvalStatus : approvalStatus // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ContentStrategyRecommendation].
extension ContentStrategyRecommendationPatterns on ContentStrategyRecommendation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentStrategyRecommendation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentStrategyRecommendation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentStrategyRecommendation value)  $default,){
final _that = this;
switch (_that) {
case _ContentStrategyRecommendation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentStrategyRecommendation value)?  $default,){
final _that = this;
switch (_that) {
case _ContentStrategyRecommendation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String topic,  String targetAudience,  String objective,  String suggestedFormat,  String captionIdea,  String suggestedCta,  List<String> hashtags,  String rationale,  ContentCreationApproach recommendedApproach,  String approachRationale,  String approvalStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentStrategyRecommendation() when $default != null:
return $default(_that.id,_that.topic,_that.targetAudience,_that.objective,_that.suggestedFormat,_that.captionIdea,_that.suggestedCta,_that.hashtags,_that.rationale,_that.recommendedApproach,_that.approachRationale,_that.approvalStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String topic,  String targetAudience,  String objective,  String suggestedFormat,  String captionIdea,  String suggestedCta,  List<String> hashtags,  String rationale,  ContentCreationApproach recommendedApproach,  String approachRationale,  String approvalStatus)  $default,) {final _that = this;
switch (_that) {
case _ContentStrategyRecommendation():
return $default(_that.id,_that.topic,_that.targetAudience,_that.objective,_that.suggestedFormat,_that.captionIdea,_that.suggestedCta,_that.hashtags,_that.rationale,_that.recommendedApproach,_that.approachRationale,_that.approvalStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String topic,  String targetAudience,  String objective,  String suggestedFormat,  String captionIdea,  String suggestedCta,  List<String> hashtags,  String rationale,  ContentCreationApproach recommendedApproach,  String approachRationale,  String approvalStatus)?  $default,) {final _that = this;
switch (_that) {
case _ContentStrategyRecommendation() when $default != null:
return $default(_that.id,_that.topic,_that.targetAudience,_that.objective,_that.suggestedFormat,_that.captionIdea,_that.suggestedCta,_that.hashtags,_that.rationale,_that.recommendedApproach,_that.approachRationale,_that.approvalStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentStrategyRecommendation implements ContentStrategyRecommendation {
  const _ContentStrategyRecommendation({required this.id, required this.topic, required this.targetAudience, required this.objective, required this.suggestedFormat, required this.captionIdea, required this.suggestedCta, final  List<String> hashtags = const <String>[], required this.rationale, required this.recommendedApproach, required this.approachRationale, this.approvalStatus = 'AWAITING_APPROVAL'}): _hashtags = hashtags;
  factory _ContentStrategyRecommendation.fromJson(Map<String, dynamic> json) => _$ContentStrategyRecommendationFromJson(json);

@override final  String id;
@override final  String topic;
@override final  String targetAudience;
@override final  String objective;
@override final  String suggestedFormat;
@override final  String captionIdea;
@override final  String suggestedCta;
 final  List<String> _hashtags;
@override@JsonKey() List<String> get hashtags {
  if (_hashtags is EqualUnmodifiableListView) return _hashtags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hashtags);
}

@override final  String rationale;
@override final  ContentCreationApproach recommendedApproach;
@override final  String approachRationale;
@override@JsonKey() final  String approvalStatus;

/// Create a copy of ContentStrategyRecommendation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentStrategyRecommendationCopyWith<_ContentStrategyRecommendation> get copyWith => __$ContentStrategyRecommendationCopyWithImpl<_ContentStrategyRecommendation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentStrategyRecommendationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentStrategyRecommendation&&(identical(other.id, id) || other.id == id)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.targetAudience, targetAudience) || other.targetAudience == targetAudience)&&(identical(other.objective, objective) || other.objective == objective)&&(identical(other.suggestedFormat, suggestedFormat) || other.suggestedFormat == suggestedFormat)&&(identical(other.captionIdea, captionIdea) || other.captionIdea == captionIdea)&&(identical(other.suggestedCta, suggestedCta) || other.suggestedCta == suggestedCta)&&const DeepCollectionEquality().equals(other._hashtags, _hashtags)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.recommendedApproach, recommendedApproach) || other.recommendedApproach == recommendedApproach)&&(identical(other.approachRationale, approachRationale) || other.approachRationale == approachRationale)&&(identical(other.approvalStatus, approvalStatus) || other.approvalStatus == approvalStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,topic,targetAudience,objective,suggestedFormat,captionIdea,suggestedCta,const DeepCollectionEquality().hash(_hashtags),rationale,recommendedApproach,approachRationale,approvalStatus);

@override
String toString() {
  return 'ContentStrategyRecommendation(id: $id, topic: $topic, targetAudience: $targetAudience, objective: $objective, suggestedFormat: $suggestedFormat, captionIdea: $captionIdea, suggestedCta: $suggestedCta, hashtags: $hashtags, rationale: $rationale, recommendedApproach: $recommendedApproach, approachRationale: $approachRationale, approvalStatus: $approvalStatus)';
}


}

/// @nodoc
abstract mixin class _$ContentStrategyRecommendationCopyWith<$Res> implements $ContentStrategyRecommendationCopyWith<$Res> {
  factory _$ContentStrategyRecommendationCopyWith(_ContentStrategyRecommendation value, $Res Function(_ContentStrategyRecommendation) _then) = __$ContentStrategyRecommendationCopyWithImpl;
@override @useResult
$Res call({
 String id, String topic, String targetAudience, String objective, String suggestedFormat, String captionIdea, String suggestedCta, List<String> hashtags, String rationale, ContentCreationApproach recommendedApproach, String approachRationale, String approvalStatus
});




}
/// @nodoc
class __$ContentStrategyRecommendationCopyWithImpl<$Res>
    implements _$ContentStrategyRecommendationCopyWith<$Res> {
  __$ContentStrategyRecommendationCopyWithImpl(this._self, this._then);

  final _ContentStrategyRecommendation _self;
  final $Res Function(_ContentStrategyRecommendation) _then;

/// Create a copy of ContentStrategyRecommendation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? topic = null,Object? targetAudience = null,Object? objective = null,Object? suggestedFormat = null,Object? captionIdea = null,Object? suggestedCta = null,Object? hashtags = null,Object? rationale = null,Object? recommendedApproach = null,Object? approachRationale = null,Object? approvalStatus = null,}) {
  return _then(_ContentStrategyRecommendation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,targetAudience: null == targetAudience ? _self.targetAudience : targetAudience // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,suggestedFormat: null == suggestedFormat ? _self.suggestedFormat : suggestedFormat // ignore: cast_nullable_to_non_nullable
as String,captionIdea: null == captionIdea ? _self.captionIdea : captionIdea // ignore: cast_nullable_to_non_nullable
as String,suggestedCta: null == suggestedCta ? _self.suggestedCta : suggestedCta // ignore: cast_nullable_to_non_nullable
as String,hashtags: null == hashtags ? _self._hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<String>,rationale: null == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String,recommendedApproach: null == recommendedApproach ? _self.recommendedApproach : recommendedApproach // ignore: cast_nullable_to_non_nullable
as ContentCreationApproach,approachRationale: null == approachRationale ? _self.approachRationale : approachRationale // ignore: cast_nullable_to_non_nullable
as String,approvalStatus: null == approvalStatus ? _self.approvalStatus : approvalStatus // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
