// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContentItem {

 String get id; String get title; String get format; ContentStatus get status; String? get caption; String? get cta; List<String> get hashtags; DateTime? get scheduledAt; bool get isAiSuggestion; String? get canvaDesignId; String? get canvaDesignTitle; String? get canvaPreviewUrl; String? get campaignId;
/// Create a copy of ContentItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentItemCopyWith<ContentItem> get copyWith => _$ContentItemCopyWithImpl<ContentItem>(this as ContentItem, _$identity);

  /// Serializes this ContentItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.format, format) || other.format == format)&&(identical(other.status, status) || other.status == status)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.cta, cta) || other.cta == cta)&&const DeepCollectionEquality().equals(other.hashtags, hashtags)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.isAiSuggestion, isAiSuggestion) || other.isAiSuggestion == isAiSuggestion)&&(identical(other.canvaDesignId, canvaDesignId) || other.canvaDesignId == canvaDesignId)&&(identical(other.canvaDesignTitle, canvaDesignTitle) || other.canvaDesignTitle == canvaDesignTitle)&&(identical(other.canvaPreviewUrl, canvaPreviewUrl) || other.canvaPreviewUrl == canvaPreviewUrl)&&(identical(other.campaignId, campaignId) || other.campaignId == campaignId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,format,status,caption,cta,const DeepCollectionEquality().hash(hashtags),scheduledAt,isAiSuggestion,canvaDesignId,canvaDesignTitle,canvaPreviewUrl,campaignId);

@override
String toString() {
  return 'ContentItem(id: $id, title: $title, format: $format, status: $status, caption: $caption, cta: $cta, hashtags: $hashtags, scheduledAt: $scheduledAt, isAiSuggestion: $isAiSuggestion, canvaDesignId: $canvaDesignId, canvaDesignTitle: $canvaDesignTitle, canvaPreviewUrl: $canvaPreviewUrl, campaignId: $campaignId)';
}


}

/// @nodoc
abstract mixin class $ContentItemCopyWith<$Res>  {
  factory $ContentItemCopyWith(ContentItem value, $Res Function(ContentItem) _then) = _$ContentItemCopyWithImpl;
@useResult
$Res call({
 String id, String title, String format, ContentStatus status, String? caption, String? cta, List<String> hashtags, DateTime? scheduledAt, bool isAiSuggestion, String? canvaDesignId, String? canvaDesignTitle, String? canvaPreviewUrl, String? campaignId
});




}
/// @nodoc
class _$ContentItemCopyWithImpl<$Res>
    implements $ContentItemCopyWith<$Res> {
  _$ContentItemCopyWithImpl(this._self, this._then);

  final ContentItem _self;
  final $Res Function(ContentItem) _then;

/// Create a copy of ContentItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? format = null,Object? status = null,Object? caption = freezed,Object? cta = freezed,Object? hashtags = null,Object? scheduledAt = freezed,Object? isAiSuggestion = null,Object? canvaDesignId = freezed,Object? canvaDesignTitle = freezed,Object? canvaPreviewUrl = freezed,Object? campaignId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ContentStatus,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,cta: freezed == cta ? _self.cta : cta // ignore: cast_nullable_to_non_nullable
as String?,hashtags: null == hashtags ? _self.hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<String>,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isAiSuggestion: null == isAiSuggestion ? _self.isAiSuggestion : isAiSuggestion // ignore: cast_nullable_to_non_nullable
as bool,canvaDesignId: freezed == canvaDesignId ? _self.canvaDesignId : canvaDesignId // ignore: cast_nullable_to_non_nullable
as String?,canvaDesignTitle: freezed == canvaDesignTitle ? _self.canvaDesignTitle : canvaDesignTitle // ignore: cast_nullable_to_non_nullable
as String?,canvaPreviewUrl: freezed == canvaPreviewUrl ? _self.canvaPreviewUrl : canvaPreviewUrl // ignore: cast_nullable_to_non_nullable
as String?,campaignId: freezed == campaignId ? _self.campaignId : campaignId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContentItem].
extension ContentItemPatterns on ContentItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentItem value)  $default,){
final _that = this;
switch (_that) {
case _ContentItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentItem value)?  $default,){
final _that = this;
switch (_that) {
case _ContentItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String format,  ContentStatus status,  String? caption,  String? cta,  List<String> hashtags,  DateTime? scheduledAt,  bool isAiSuggestion,  String? canvaDesignId,  String? canvaDesignTitle,  String? canvaPreviewUrl,  String? campaignId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentItem() when $default != null:
return $default(_that.id,_that.title,_that.format,_that.status,_that.caption,_that.cta,_that.hashtags,_that.scheduledAt,_that.isAiSuggestion,_that.canvaDesignId,_that.canvaDesignTitle,_that.canvaPreviewUrl,_that.campaignId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String format,  ContentStatus status,  String? caption,  String? cta,  List<String> hashtags,  DateTime? scheduledAt,  bool isAiSuggestion,  String? canvaDesignId,  String? canvaDesignTitle,  String? canvaPreviewUrl,  String? campaignId)  $default,) {final _that = this;
switch (_that) {
case _ContentItem():
return $default(_that.id,_that.title,_that.format,_that.status,_that.caption,_that.cta,_that.hashtags,_that.scheduledAt,_that.isAiSuggestion,_that.canvaDesignId,_that.canvaDesignTitle,_that.canvaPreviewUrl,_that.campaignId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String format,  ContentStatus status,  String? caption,  String? cta,  List<String> hashtags,  DateTime? scheduledAt,  bool isAiSuggestion,  String? canvaDesignId,  String? canvaDesignTitle,  String? canvaPreviewUrl,  String? campaignId)?  $default,) {final _that = this;
switch (_that) {
case _ContentItem() when $default != null:
return $default(_that.id,_that.title,_that.format,_that.status,_that.caption,_that.cta,_that.hashtags,_that.scheduledAt,_that.isAiSuggestion,_that.canvaDesignId,_that.canvaDesignTitle,_that.canvaPreviewUrl,_that.campaignId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContentItem implements ContentItem {
  const _ContentItem({required this.id, required this.title, required this.format, required this.status, this.caption, this.cta, final  List<String> hashtags = const <String>[], this.scheduledAt, this.isAiSuggestion = false, this.canvaDesignId, this.canvaDesignTitle, this.canvaPreviewUrl, this.campaignId}): _hashtags = hashtags;
  factory _ContentItem.fromJson(Map<String, dynamic> json) => _$ContentItemFromJson(json);

@override final  String id;
@override final  String title;
@override final  String format;
@override final  ContentStatus status;
@override final  String? caption;
@override final  String? cta;
 final  List<String> _hashtags;
@override@JsonKey() List<String> get hashtags {
  if (_hashtags is EqualUnmodifiableListView) return _hashtags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hashtags);
}

@override final  DateTime? scheduledAt;
@override@JsonKey() final  bool isAiSuggestion;
@override final  String? canvaDesignId;
@override final  String? canvaDesignTitle;
@override final  String? canvaPreviewUrl;
@override final  String? campaignId;

/// Create a copy of ContentItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentItemCopyWith<_ContentItem> get copyWith => __$ContentItemCopyWithImpl<_ContentItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.format, format) || other.format == format)&&(identical(other.status, status) || other.status == status)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.cta, cta) || other.cta == cta)&&const DeepCollectionEquality().equals(other._hashtags, _hashtags)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.isAiSuggestion, isAiSuggestion) || other.isAiSuggestion == isAiSuggestion)&&(identical(other.canvaDesignId, canvaDesignId) || other.canvaDesignId == canvaDesignId)&&(identical(other.canvaDesignTitle, canvaDesignTitle) || other.canvaDesignTitle == canvaDesignTitle)&&(identical(other.canvaPreviewUrl, canvaPreviewUrl) || other.canvaPreviewUrl == canvaPreviewUrl)&&(identical(other.campaignId, campaignId) || other.campaignId == campaignId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,format,status,caption,cta,const DeepCollectionEquality().hash(_hashtags),scheduledAt,isAiSuggestion,canvaDesignId,canvaDesignTitle,canvaPreviewUrl,campaignId);

@override
String toString() {
  return 'ContentItem(id: $id, title: $title, format: $format, status: $status, caption: $caption, cta: $cta, hashtags: $hashtags, scheduledAt: $scheduledAt, isAiSuggestion: $isAiSuggestion, canvaDesignId: $canvaDesignId, canvaDesignTitle: $canvaDesignTitle, canvaPreviewUrl: $canvaPreviewUrl, campaignId: $campaignId)';
}


}

/// @nodoc
abstract mixin class _$ContentItemCopyWith<$Res> implements $ContentItemCopyWith<$Res> {
  factory _$ContentItemCopyWith(_ContentItem value, $Res Function(_ContentItem) _then) = __$ContentItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String format, ContentStatus status, String? caption, String? cta, List<String> hashtags, DateTime? scheduledAt, bool isAiSuggestion, String? canvaDesignId, String? canvaDesignTitle, String? canvaPreviewUrl, String? campaignId
});




}
/// @nodoc
class __$ContentItemCopyWithImpl<$Res>
    implements _$ContentItemCopyWith<$Res> {
  __$ContentItemCopyWithImpl(this._self, this._then);

  final _ContentItem _self;
  final $Res Function(_ContentItem) _then;

/// Create a copy of ContentItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? format = null,Object? status = null,Object? caption = freezed,Object? cta = freezed,Object? hashtags = null,Object? scheduledAt = freezed,Object? isAiSuggestion = null,Object? canvaDesignId = freezed,Object? canvaDesignTitle = freezed,Object? canvaPreviewUrl = freezed,Object? campaignId = freezed,}) {
  return _then(_ContentItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ContentStatus,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,cta: freezed == cta ? _self.cta : cta // ignore: cast_nullable_to_non_nullable
as String?,hashtags: null == hashtags ? _self._hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<String>,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isAiSuggestion: null == isAiSuggestion ? _self.isAiSuggestion : isAiSuggestion // ignore: cast_nullable_to_non_nullable
as bool,canvaDesignId: freezed == canvaDesignId ? _self.canvaDesignId : canvaDesignId // ignore: cast_nullable_to_non_nullable
as String?,canvaDesignTitle: freezed == canvaDesignTitle ? _self.canvaDesignTitle : canvaDesignTitle // ignore: cast_nullable_to_non_nullable
as String?,canvaPreviewUrl: freezed == canvaPreviewUrl ? _self.canvaPreviewUrl : canvaPreviewUrl // ignore: cast_nullable_to_non_nullable
as String?,campaignId: freezed == campaignId ? _self.campaignId : campaignId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
