// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardOverview {

 InstagramAccount? get connectedAccount; AudienceSummary? get audienceOverview; List<PerformancePoint> get recentPerformance; List<TrendingTopicSummary> get trendingTopics; List<AiRecommendationSummary> get aiRecommendations; int get pendingApprovalsCount; List<ResearchReportSummary> get recentReports;
/// Create a copy of DashboardOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardOverviewCopyWith<DashboardOverview> get copyWith => _$DashboardOverviewCopyWithImpl<DashboardOverview>(this as DashboardOverview, _$identity);

  /// Serializes this DashboardOverview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardOverview&&(identical(other.connectedAccount, connectedAccount) || other.connectedAccount == connectedAccount)&&(identical(other.audienceOverview, audienceOverview) || other.audienceOverview == audienceOverview)&&const DeepCollectionEquality().equals(other.recentPerformance, recentPerformance)&&const DeepCollectionEquality().equals(other.trendingTopics, trendingTopics)&&const DeepCollectionEquality().equals(other.aiRecommendations, aiRecommendations)&&(identical(other.pendingApprovalsCount, pendingApprovalsCount) || other.pendingApprovalsCount == pendingApprovalsCount)&&const DeepCollectionEquality().equals(other.recentReports, recentReports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,connectedAccount,audienceOverview,const DeepCollectionEquality().hash(recentPerformance),const DeepCollectionEquality().hash(trendingTopics),const DeepCollectionEquality().hash(aiRecommendations),pendingApprovalsCount,const DeepCollectionEquality().hash(recentReports));

@override
String toString() {
  return 'DashboardOverview(connectedAccount: $connectedAccount, audienceOverview: $audienceOverview, recentPerformance: $recentPerformance, trendingTopics: $trendingTopics, aiRecommendations: $aiRecommendations, pendingApprovalsCount: $pendingApprovalsCount, recentReports: $recentReports)';
}


}

/// @nodoc
abstract mixin class $DashboardOverviewCopyWith<$Res>  {
  factory $DashboardOverviewCopyWith(DashboardOverview value, $Res Function(DashboardOverview) _then) = _$DashboardOverviewCopyWithImpl;
@useResult
$Res call({
 InstagramAccount? connectedAccount, AudienceSummary? audienceOverview, List<PerformancePoint> recentPerformance, List<TrendingTopicSummary> trendingTopics, List<AiRecommendationSummary> aiRecommendations, int pendingApprovalsCount, List<ResearchReportSummary> recentReports
});


$InstagramAccountCopyWith<$Res>? get connectedAccount;$AudienceSummaryCopyWith<$Res>? get audienceOverview;

}
/// @nodoc
class _$DashboardOverviewCopyWithImpl<$Res>
    implements $DashboardOverviewCopyWith<$Res> {
  _$DashboardOverviewCopyWithImpl(this._self, this._then);

  final DashboardOverview _self;
  final $Res Function(DashboardOverview) _then;

/// Create a copy of DashboardOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? connectedAccount = freezed,Object? audienceOverview = freezed,Object? recentPerformance = null,Object? trendingTopics = null,Object? aiRecommendations = null,Object? pendingApprovalsCount = null,Object? recentReports = null,}) {
  return _then(_self.copyWith(
connectedAccount: freezed == connectedAccount ? _self.connectedAccount : connectedAccount // ignore: cast_nullable_to_non_nullable
as InstagramAccount?,audienceOverview: freezed == audienceOverview ? _self.audienceOverview : audienceOverview // ignore: cast_nullable_to_non_nullable
as AudienceSummary?,recentPerformance: null == recentPerformance ? _self.recentPerformance : recentPerformance // ignore: cast_nullable_to_non_nullable
as List<PerformancePoint>,trendingTopics: null == trendingTopics ? _self.trendingTopics : trendingTopics // ignore: cast_nullable_to_non_nullable
as List<TrendingTopicSummary>,aiRecommendations: null == aiRecommendations ? _self.aiRecommendations : aiRecommendations // ignore: cast_nullable_to_non_nullable
as List<AiRecommendationSummary>,pendingApprovalsCount: null == pendingApprovalsCount ? _self.pendingApprovalsCount : pendingApprovalsCount // ignore: cast_nullable_to_non_nullable
as int,recentReports: null == recentReports ? _self.recentReports : recentReports // ignore: cast_nullable_to_non_nullable
as List<ResearchReportSummary>,
  ));
}
/// Create a copy of DashboardOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InstagramAccountCopyWith<$Res>? get connectedAccount {
    if (_self.connectedAccount == null) {
    return null;
  }

  return $InstagramAccountCopyWith<$Res>(_self.connectedAccount!, (value) {
    return _then(_self.copyWith(connectedAccount: value));
  });
}/// Create a copy of DashboardOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudienceSummaryCopyWith<$Res>? get audienceOverview {
    if (_self.audienceOverview == null) {
    return null;
  }

  return $AudienceSummaryCopyWith<$Res>(_self.audienceOverview!, (value) {
    return _then(_self.copyWith(audienceOverview: value));
  });
}
}


/// Adds pattern-matching-related methods to [DashboardOverview].
extension DashboardOverviewPatterns on DashboardOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardOverview value)  $default,){
final _that = this;
switch (_that) {
case _DashboardOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardOverview value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InstagramAccount? connectedAccount,  AudienceSummary? audienceOverview,  List<PerformancePoint> recentPerformance,  List<TrendingTopicSummary> trendingTopics,  List<AiRecommendationSummary> aiRecommendations,  int pendingApprovalsCount,  List<ResearchReportSummary> recentReports)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardOverview() when $default != null:
return $default(_that.connectedAccount,_that.audienceOverview,_that.recentPerformance,_that.trendingTopics,_that.aiRecommendations,_that.pendingApprovalsCount,_that.recentReports);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InstagramAccount? connectedAccount,  AudienceSummary? audienceOverview,  List<PerformancePoint> recentPerformance,  List<TrendingTopicSummary> trendingTopics,  List<AiRecommendationSummary> aiRecommendations,  int pendingApprovalsCount,  List<ResearchReportSummary> recentReports)  $default,) {final _that = this;
switch (_that) {
case _DashboardOverview():
return $default(_that.connectedAccount,_that.audienceOverview,_that.recentPerformance,_that.trendingTopics,_that.aiRecommendations,_that.pendingApprovalsCount,_that.recentReports);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InstagramAccount? connectedAccount,  AudienceSummary? audienceOverview,  List<PerformancePoint> recentPerformance,  List<TrendingTopicSummary> trendingTopics,  List<AiRecommendationSummary> aiRecommendations,  int pendingApprovalsCount,  List<ResearchReportSummary> recentReports)?  $default,) {final _that = this;
switch (_that) {
case _DashboardOverview() when $default != null:
return $default(_that.connectedAccount,_that.audienceOverview,_that.recentPerformance,_that.trendingTopics,_that.aiRecommendations,_that.pendingApprovalsCount,_that.recentReports);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardOverview implements DashboardOverview {
  const _DashboardOverview({this.connectedAccount, this.audienceOverview, final  List<PerformancePoint> recentPerformance = const <PerformancePoint>[], final  List<TrendingTopicSummary> trendingTopics = const <TrendingTopicSummary>[], final  List<AiRecommendationSummary> aiRecommendations = const <AiRecommendationSummary>[], this.pendingApprovalsCount = 0, final  List<ResearchReportSummary> recentReports = const <ResearchReportSummary>[]}): _recentPerformance = recentPerformance,_trendingTopics = trendingTopics,_aiRecommendations = aiRecommendations,_recentReports = recentReports;
  factory _DashboardOverview.fromJson(Map<String, dynamic> json) => _$DashboardOverviewFromJson(json);

@override final  InstagramAccount? connectedAccount;
@override final  AudienceSummary? audienceOverview;
 final  List<PerformancePoint> _recentPerformance;
@override@JsonKey() List<PerformancePoint> get recentPerformance {
  if (_recentPerformance is EqualUnmodifiableListView) return _recentPerformance;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentPerformance);
}

 final  List<TrendingTopicSummary> _trendingTopics;
@override@JsonKey() List<TrendingTopicSummary> get trendingTopics {
  if (_trendingTopics is EqualUnmodifiableListView) return _trendingTopics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trendingTopics);
}

 final  List<AiRecommendationSummary> _aiRecommendations;
@override@JsonKey() List<AiRecommendationSummary> get aiRecommendations {
  if (_aiRecommendations is EqualUnmodifiableListView) return _aiRecommendations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_aiRecommendations);
}

@override@JsonKey() final  int pendingApprovalsCount;
 final  List<ResearchReportSummary> _recentReports;
@override@JsonKey() List<ResearchReportSummary> get recentReports {
  if (_recentReports is EqualUnmodifiableListView) return _recentReports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentReports);
}


/// Create a copy of DashboardOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardOverviewCopyWith<_DashboardOverview> get copyWith => __$DashboardOverviewCopyWithImpl<_DashboardOverview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardOverviewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardOverview&&(identical(other.connectedAccount, connectedAccount) || other.connectedAccount == connectedAccount)&&(identical(other.audienceOverview, audienceOverview) || other.audienceOverview == audienceOverview)&&const DeepCollectionEquality().equals(other._recentPerformance, _recentPerformance)&&const DeepCollectionEquality().equals(other._trendingTopics, _trendingTopics)&&const DeepCollectionEquality().equals(other._aiRecommendations, _aiRecommendations)&&(identical(other.pendingApprovalsCount, pendingApprovalsCount) || other.pendingApprovalsCount == pendingApprovalsCount)&&const DeepCollectionEquality().equals(other._recentReports, _recentReports));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,connectedAccount,audienceOverview,const DeepCollectionEquality().hash(_recentPerformance),const DeepCollectionEquality().hash(_trendingTopics),const DeepCollectionEquality().hash(_aiRecommendations),pendingApprovalsCount,const DeepCollectionEquality().hash(_recentReports));

@override
String toString() {
  return 'DashboardOverview(connectedAccount: $connectedAccount, audienceOverview: $audienceOverview, recentPerformance: $recentPerformance, trendingTopics: $trendingTopics, aiRecommendations: $aiRecommendations, pendingApprovalsCount: $pendingApprovalsCount, recentReports: $recentReports)';
}


}

/// @nodoc
abstract mixin class _$DashboardOverviewCopyWith<$Res> implements $DashboardOverviewCopyWith<$Res> {
  factory _$DashboardOverviewCopyWith(_DashboardOverview value, $Res Function(_DashboardOverview) _then) = __$DashboardOverviewCopyWithImpl;
@override @useResult
$Res call({
 InstagramAccount? connectedAccount, AudienceSummary? audienceOverview, List<PerformancePoint> recentPerformance, List<TrendingTopicSummary> trendingTopics, List<AiRecommendationSummary> aiRecommendations, int pendingApprovalsCount, List<ResearchReportSummary> recentReports
});


@override $InstagramAccountCopyWith<$Res>? get connectedAccount;@override $AudienceSummaryCopyWith<$Res>? get audienceOverview;

}
/// @nodoc
class __$DashboardOverviewCopyWithImpl<$Res>
    implements _$DashboardOverviewCopyWith<$Res> {
  __$DashboardOverviewCopyWithImpl(this._self, this._then);

  final _DashboardOverview _self;
  final $Res Function(_DashboardOverview) _then;

/// Create a copy of DashboardOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? connectedAccount = freezed,Object? audienceOverview = freezed,Object? recentPerformance = null,Object? trendingTopics = null,Object? aiRecommendations = null,Object? pendingApprovalsCount = null,Object? recentReports = null,}) {
  return _then(_DashboardOverview(
connectedAccount: freezed == connectedAccount ? _self.connectedAccount : connectedAccount // ignore: cast_nullable_to_non_nullable
as InstagramAccount?,audienceOverview: freezed == audienceOverview ? _self.audienceOverview : audienceOverview // ignore: cast_nullable_to_non_nullable
as AudienceSummary?,recentPerformance: null == recentPerformance ? _self._recentPerformance : recentPerformance // ignore: cast_nullable_to_non_nullable
as List<PerformancePoint>,trendingTopics: null == trendingTopics ? _self._trendingTopics : trendingTopics // ignore: cast_nullable_to_non_nullable
as List<TrendingTopicSummary>,aiRecommendations: null == aiRecommendations ? _self._aiRecommendations : aiRecommendations // ignore: cast_nullable_to_non_nullable
as List<AiRecommendationSummary>,pendingApprovalsCount: null == pendingApprovalsCount ? _self.pendingApprovalsCount : pendingApprovalsCount // ignore: cast_nullable_to_non_nullable
as int,recentReports: null == recentReports ? _self._recentReports : recentReports // ignore: cast_nullable_to_non_nullable
as List<ResearchReportSummary>,
  ));
}

/// Create a copy of DashboardOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InstagramAccountCopyWith<$Res>? get connectedAccount {
    if (_self.connectedAccount == null) {
    return null;
  }

  return $InstagramAccountCopyWith<$Res>(_self.connectedAccount!, (value) {
    return _then(_self.copyWith(connectedAccount: value));
  });
}/// Create a copy of DashboardOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AudienceSummaryCopyWith<$Res>? get audienceOverview {
    if (_self.audienceOverview == null) {
    return null;
  }

  return $AudienceSummaryCopyWith<$Res>(_self.audienceOverview!, (value) {
    return _then(_self.copyWith(audienceOverview: value));
  });
}
}


/// @nodoc
mixin _$AudienceSummary {

 List<String> get topInterests; List<String> get topLocations; String? get primaryAgeRange; String? get peakEngagementWindow;
/// Create a copy of AudienceSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudienceSummaryCopyWith<AudienceSummary> get copyWith => _$AudienceSummaryCopyWithImpl<AudienceSummary>(this as AudienceSummary, _$identity);

  /// Serializes this AudienceSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudienceSummary&&const DeepCollectionEquality().equals(other.topInterests, topInterests)&&const DeepCollectionEquality().equals(other.topLocations, topLocations)&&(identical(other.primaryAgeRange, primaryAgeRange) || other.primaryAgeRange == primaryAgeRange)&&(identical(other.peakEngagementWindow, peakEngagementWindow) || other.peakEngagementWindow == peakEngagementWindow));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(topInterests),const DeepCollectionEquality().hash(topLocations),primaryAgeRange,peakEngagementWindow);

@override
String toString() {
  return 'AudienceSummary(topInterests: $topInterests, topLocations: $topLocations, primaryAgeRange: $primaryAgeRange, peakEngagementWindow: $peakEngagementWindow)';
}


}

/// @nodoc
abstract mixin class $AudienceSummaryCopyWith<$Res>  {
  factory $AudienceSummaryCopyWith(AudienceSummary value, $Res Function(AudienceSummary) _then) = _$AudienceSummaryCopyWithImpl;
@useResult
$Res call({
 List<String> topInterests, List<String> topLocations, String? primaryAgeRange, String? peakEngagementWindow
});




}
/// @nodoc
class _$AudienceSummaryCopyWithImpl<$Res>
    implements $AudienceSummaryCopyWith<$Res> {
  _$AudienceSummaryCopyWithImpl(this._self, this._then);

  final AudienceSummary _self;
  final $Res Function(AudienceSummary) _then;

/// Create a copy of AudienceSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topInterests = null,Object? topLocations = null,Object? primaryAgeRange = freezed,Object? peakEngagementWindow = freezed,}) {
  return _then(_self.copyWith(
topInterests: null == topInterests ? _self.topInterests : topInterests // ignore: cast_nullable_to_non_nullable
as List<String>,topLocations: null == topLocations ? _self.topLocations : topLocations // ignore: cast_nullable_to_non_nullable
as List<String>,primaryAgeRange: freezed == primaryAgeRange ? _self.primaryAgeRange : primaryAgeRange // ignore: cast_nullable_to_non_nullable
as String?,peakEngagementWindow: freezed == peakEngagementWindow ? _self.peakEngagementWindow : peakEngagementWindow // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudienceSummary].
extension AudienceSummaryPatterns on AudienceSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudienceSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudienceSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudienceSummary value)  $default,){
final _that = this;
switch (_that) {
case _AudienceSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudienceSummary value)?  $default,){
final _that = this;
switch (_that) {
case _AudienceSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> topInterests,  List<String> topLocations,  String? primaryAgeRange,  String? peakEngagementWindow)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudienceSummary() when $default != null:
return $default(_that.topInterests,_that.topLocations,_that.primaryAgeRange,_that.peakEngagementWindow);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> topInterests,  List<String> topLocations,  String? primaryAgeRange,  String? peakEngagementWindow)  $default,) {final _that = this;
switch (_that) {
case _AudienceSummary():
return $default(_that.topInterests,_that.topLocations,_that.primaryAgeRange,_that.peakEngagementWindow);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> topInterests,  List<String> topLocations,  String? primaryAgeRange,  String? peakEngagementWindow)?  $default,) {final _that = this;
switch (_that) {
case _AudienceSummary() when $default != null:
return $default(_that.topInterests,_that.topLocations,_that.primaryAgeRange,_that.peakEngagementWindow);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudienceSummary implements AudienceSummary {
  const _AudienceSummary({final  List<String> topInterests = const <String>[], final  List<String> topLocations = const <String>[], this.primaryAgeRange, this.peakEngagementWindow}): _topInterests = topInterests,_topLocations = topLocations;
  factory _AudienceSummary.fromJson(Map<String, dynamic> json) => _$AudienceSummaryFromJson(json);

 final  List<String> _topInterests;
@override@JsonKey() List<String> get topInterests {
  if (_topInterests is EqualUnmodifiableListView) return _topInterests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topInterests);
}

 final  List<String> _topLocations;
@override@JsonKey() List<String> get topLocations {
  if (_topLocations is EqualUnmodifiableListView) return _topLocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topLocations);
}

@override final  String? primaryAgeRange;
@override final  String? peakEngagementWindow;

/// Create a copy of AudienceSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudienceSummaryCopyWith<_AudienceSummary> get copyWith => __$AudienceSummaryCopyWithImpl<_AudienceSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudienceSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudienceSummary&&const DeepCollectionEquality().equals(other._topInterests, _topInterests)&&const DeepCollectionEquality().equals(other._topLocations, _topLocations)&&(identical(other.primaryAgeRange, primaryAgeRange) || other.primaryAgeRange == primaryAgeRange)&&(identical(other.peakEngagementWindow, peakEngagementWindow) || other.peakEngagementWindow == peakEngagementWindow));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_topInterests),const DeepCollectionEquality().hash(_topLocations),primaryAgeRange,peakEngagementWindow);

@override
String toString() {
  return 'AudienceSummary(topInterests: $topInterests, topLocations: $topLocations, primaryAgeRange: $primaryAgeRange, peakEngagementWindow: $peakEngagementWindow)';
}


}

/// @nodoc
abstract mixin class _$AudienceSummaryCopyWith<$Res> implements $AudienceSummaryCopyWith<$Res> {
  factory _$AudienceSummaryCopyWith(_AudienceSummary value, $Res Function(_AudienceSummary) _then) = __$AudienceSummaryCopyWithImpl;
@override @useResult
$Res call({
 List<String> topInterests, List<String> topLocations, String? primaryAgeRange, String? peakEngagementWindow
});




}
/// @nodoc
class __$AudienceSummaryCopyWithImpl<$Res>
    implements _$AudienceSummaryCopyWith<$Res> {
  __$AudienceSummaryCopyWithImpl(this._self, this._then);

  final _AudienceSummary _self;
  final $Res Function(_AudienceSummary) _then;

/// Create a copy of AudienceSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topInterests = null,Object? topLocations = null,Object? primaryAgeRange = freezed,Object? peakEngagementWindow = freezed,}) {
  return _then(_AudienceSummary(
topInterests: null == topInterests ? _self._topInterests : topInterests // ignore: cast_nullable_to_non_nullable
as List<String>,topLocations: null == topLocations ? _self._topLocations : topLocations // ignore: cast_nullable_to_non_nullable
as List<String>,primaryAgeRange: freezed == primaryAgeRange ? _self.primaryAgeRange : primaryAgeRange // ignore: cast_nullable_to_non_nullable
as String?,peakEngagementWindow: freezed == peakEngagementWindow ? _self.peakEngagementWindow : peakEngagementWindow // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PerformancePoint {

 String get label; int get reach; int get engagements;
/// Create a copy of PerformancePoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PerformancePointCopyWith<PerformancePoint> get copyWith => _$PerformancePointCopyWithImpl<PerformancePoint>(this as PerformancePoint, _$identity);

  /// Serializes this PerformancePoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PerformancePoint&&(identical(other.label, label) || other.label == label)&&(identical(other.reach, reach) || other.reach == reach)&&(identical(other.engagements, engagements) || other.engagements == engagements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,reach,engagements);

@override
String toString() {
  return 'PerformancePoint(label: $label, reach: $reach, engagements: $engagements)';
}


}

/// @nodoc
abstract mixin class $PerformancePointCopyWith<$Res>  {
  factory $PerformancePointCopyWith(PerformancePoint value, $Res Function(PerformancePoint) _then) = _$PerformancePointCopyWithImpl;
@useResult
$Res call({
 String label, int reach, int engagements
});




}
/// @nodoc
class _$PerformancePointCopyWithImpl<$Res>
    implements $PerformancePointCopyWith<$Res> {
  _$PerformancePointCopyWithImpl(this._self, this._then);

  final PerformancePoint _self;
  final $Res Function(PerformancePoint) _then;

/// Create a copy of PerformancePoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? reach = null,Object? engagements = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,reach: null == reach ? _self.reach : reach // ignore: cast_nullable_to_non_nullable
as int,engagements: null == engagements ? _self.engagements : engagements // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PerformancePoint].
extension PerformancePointPatterns on PerformancePoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PerformancePoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PerformancePoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PerformancePoint value)  $default,){
final _that = this;
switch (_that) {
case _PerformancePoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PerformancePoint value)?  $default,){
final _that = this;
switch (_that) {
case _PerformancePoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  int reach,  int engagements)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PerformancePoint() when $default != null:
return $default(_that.label,_that.reach,_that.engagements);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  int reach,  int engagements)  $default,) {final _that = this;
switch (_that) {
case _PerformancePoint():
return $default(_that.label,_that.reach,_that.engagements);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  int reach,  int engagements)?  $default,) {final _that = this;
switch (_that) {
case _PerformancePoint() when $default != null:
return $default(_that.label,_that.reach,_that.engagements);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PerformancePoint implements PerformancePoint {
  const _PerformancePoint({required this.label, required this.reach, required this.engagements});
  factory _PerformancePoint.fromJson(Map<String, dynamic> json) => _$PerformancePointFromJson(json);

@override final  String label;
@override final  int reach;
@override final  int engagements;

/// Create a copy of PerformancePoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PerformancePointCopyWith<_PerformancePoint> get copyWith => __$PerformancePointCopyWithImpl<_PerformancePoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PerformancePointToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PerformancePoint&&(identical(other.label, label) || other.label == label)&&(identical(other.reach, reach) || other.reach == reach)&&(identical(other.engagements, engagements) || other.engagements == engagements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,reach,engagements);

@override
String toString() {
  return 'PerformancePoint(label: $label, reach: $reach, engagements: $engagements)';
}


}

/// @nodoc
abstract mixin class _$PerformancePointCopyWith<$Res> implements $PerformancePointCopyWith<$Res> {
  factory _$PerformancePointCopyWith(_PerformancePoint value, $Res Function(_PerformancePoint) _then) = __$PerformancePointCopyWithImpl;
@override @useResult
$Res call({
 String label, int reach, int engagements
});




}
/// @nodoc
class __$PerformancePointCopyWithImpl<$Res>
    implements _$PerformancePointCopyWith<$Res> {
  __$PerformancePointCopyWithImpl(this._self, this._then);

  final _PerformancePoint _self;
  final $Res Function(_PerformancePoint) _then;

/// Create a copy of PerformancePoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? reach = null,Object? engagements = null,}) {
  return _then(_PerformancePoint(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,reach: null == reach ? _self.reach : reach // ignore: cast_nullable_to_non_nullable
as int,engagements: null == engagements ? _self.engagements : engagements // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TrendingTopicSummary {

 String get id; String get topic; String get relevanceSummary; String? get sourceUrl;
/// Create a copy of TrendingTopicSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrendingTopicSummaryCopyWith<TrendingTopicSummary> get copyWith => _$TrendingTopicSummaryCopyWithImpl<TrendingTopicSummary>(this as TrendingTopicSummary, _$identity);

  /// Serializes this TrendingTopicSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrendingTopicSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.relevanceSummary, relevanceSummary) || other.relevanceSummary == relevanceSummary)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,topic,relevanceSummary,sourceUrl);

@override
String toString() {
  return 'TrendingTopicSummary(id: $id, topic: $topic, relevanceSummary: $relevanceSummary, sourceUrl: $sourceUrl)';
}


}

/// @nodoc
abstract mixin class $TrendingTopicSummaryCopyWith<$Res>  {
  factory $TrendingTopicSummaryCopyWith(TrendingTopicSummary value, $Res Function(TrendingTopicSummary) _then) = _$TrendingTopicSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String topic, String relevanceSummary, String? sourceUrl
});




}
/// @nodoc
class _$TrendingTopicSummaryCopyWithImpl<$Res>
    implements $TrendingTopicSummaryCopyWith<$Res> {
  _$TrendingTopicSummaryCopyWithImpl(this._self, this._then);

  final TrendingTopicSummary _self;
  final $Res Function(TrendingTopicSummary) _then;

/// Create a copy of TrendingTopicSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? topic = null,Object? relevanceSummary = null,Object? sourceUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,relevanceSummary: null == relevanceSummary ? _self.relevanceSummary : relevanceSummary // ignore: cast_nullable_to_non_nullable
as String,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrendingTopicSummary].
extension TrendingTopicSummaryPatterns on TrendingTopicSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrendingTopicSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrendingTopicSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrendingTopicSummary value)  $default,){
final _that = this;
switch (_that) {
case _TrendingTopicSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrendingTopicSummary value)?  $default,){
final _that = this;
switch (_that) {
case _TrendingTopicSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String topic,  String relevanceSummary,  String? sourceUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrendingTopicSummary() when $default != null:
return $default(_that.id,_that.topic,_that.relevanceSummary,_that.sourceUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String topic,  String relevanceSummary,  String? sourceUrl)  $default,) {final _that = this;
switch (_that) {
case _TrendingTopicSummary():
return $default(_that.id,_that.topic,_that.relevanceSummary,_that.sourceUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String topic,  String relevanceSummary,  String? sourceUrl)?  $default,) {final _that = this;
switch (_that) {
case _TrendingTopicSummary() when $default != null:
return $default(_that.id,_that.topic,_that.relevanceSummary,_that.sourceUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrendingTopicSummary implements TrendingTopicSummary {
  const _TrendingTopicSummary({required this.id, required this.topic, required this.relevanceSummary, this.sourceUrl});
  factory _TrendingTopicSummary.fromJson(Map<String, dynamic> json) => _$TrendingTopicSummaryFromJson(json);

@override final  String id;
@override final  String topic;
@override final  String relevanceSummary;
@override final  String? sourceUrl;

/// Create a copy of TrendingTopicSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrendingTopicSummaryCopyWith<_TrendingTopicSummary> get copyWith => __$TrendingTopicSummaryCopyWithImpl<_TrendingTopicSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrendingTopicSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrendingTopicSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.relevanceSummary, relevanceSummary) || other.relevanceSummary == relevanceSummary)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,topic,relevanceSummary,sourceUrl);

@override
String toString() {
  return 'TrendingTopicSummary(id: $id, topic: $topic, relevanceSummary: $relevanceSummary, sourceUrl: $sourceUrl)';
}


}

/// @nodoc
abstract mixin class _$TrendingTopicSummaryCopyWith<$Res> implements $TrendingTopicSummaryCopyWith<$Res> {
  factory _$TrendingTopicSummaryCopyWith(_TrendingTopicSummary value, $Res Function(_TrendingTopicSummary) _then) = __$TrendingTopicSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String topic, String relevanceSummary, String? sourceUrl
});




}
/// @nodoc
class __$TrendingTopicSummaryCopyWithImpl<$Res>
    implements _$TrendingTopicSummaryCopyWith<$Res> {
  __$TrendingTopicSummaryCopyWithImpl(this._self, this._then);

  final _TrendingTopicSummary _self;
  final $Res Function(_TrendingTopicSummary) _then;

/// Create a copy of TrendingTopicSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? topic = null,Object? relevanceSummary = null,Object? sourceUrl = freezed,}) {
  return _then(_TrendingTopicSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,relevanceSummary: null == relevanceSummary ? _self.relevanceSummary : relevanceSummary // ignore: cast_nullable_to_non_nullable
as String,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AiRecommendationSummary {

 String get id; String get title; String get category; String get rationale; String get approvalStatus;
/// Create a copy of AiRecommendationSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiRecommendationSummaryCopyWith<AiRecommendationSummary> get copyWith => _$AiRecommendationSummaryCopyWithImpl<AiRecommendationSummary>(this as AiRecommendationSummary, _$identity);

  /// Serializes this AiRecommendationSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiRecommendationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.approvalStatus, approvalStatus) || other.approvalStatus == approvalStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,category,rationale,approvalStatus);

@override
String toString() {
  return 'AiRecommendationSummary(id: $id, title: $title, category: $category, rationale: $rationale, approvalStatus: $approvalStatus)';
}


}

/// @nodoc
abstract mixin class $AiRecommendationSummaryCopyWith<$Res>  {
  factory $AiRecommendationSummaryCopyWith(AiRecommendationSummary value, $Res Function(AiRecommendationSummary) _then) = _$AiRecommendationSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String title, String category, String rationale, String approvalStatus
});




}
/// @nodoc
class _$AiRecommendationSummaryCopyWithImpl<$Res>
    implements $AiRecommendationSummaryCopyWith<$Res> {
  _$AiRecommendationSummaryCopyWithImpl(this._self, this._then);

  final AiRecommendationSummary _self;
  final $Res Function(AiRecommendationSummary) _then;

/// Create a copy of AiRecommendationSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? category = null,Object? rationale = null,Object? approvalStatus = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,rationale: null == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String,approvalStatus: null == approvalStatus ? _self.approvalStatus : approvalStatus // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AiRecommendationSummary].
extension AiRecommendationSummaryPatterns on AiRecommendationSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiRecommendationSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiRecommendationSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiRecommendationSummary value)  $default,){
final _that = this;
switch (_that) {
case _AiRecommendationSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiRecommendationSummary value)?  $default,){
final _that = this;
switch (_that) {
case _AiRecommendationSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String category,  String rationale,  String approvalStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiRecommendationSummary() when $default != null:
return $default(_that.id,_that.title,_that.category,_that.rationale,_that.approvalStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String category,  String rationale,  String approvalStatus)  $default,) {final _that = this;
switch (_that) {
case _AiRecommendationSummary():
return $default(_that.id,_that.title,_that.category,_that.rationale,_that.approvalStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String category,  String rationale,  String approvalStatus)?  $default,) {final _that = this;
switch (_that) {
case _AiRecommendationSummary() when $default != null:
return $default(_that.id,_that.title,_that.category,_that.rationale,_that.approvalStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AiRecommendationSummary implements AiRecommendationSummary {
  const _AiRecommendationSummary({required this.id, required this.title, required this.category, required this.rationale, required this.approvalStatus});
  factory _AiRecommendationSummary.fromJson(Map<String, dynamic> json) => _$AiRecommendationSummaryFromJson(json);

@override final  String id;
@override final  String title;
@override final  String category;
@override final  String rationale;
@override final  String approvalStatus;

/// Create a copy of AiRecommendationSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiRecommendationSummaryCopyWith<_AiRecommendationSummary> get copyWith => __$AiRecommendationSummaryCopyWithImpl<_AiRecommendationSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AiRecommendationSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiRecommendationSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.rationale, rationale) || other.rationale == rationale)&&(identical(other.approvalStatus, approvalStatus) || other.approvalStatus == approvalStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,category,rationale,approvalStatus);

@override
String toString() {
  return 'AiRecommendationSummary(id: $id, title: $title, category: $category, rationale: $rationale, approvalStatus: $approvalStatus)';
}


}

/// @nodoc
abstract mixin class _$AiRecommendationSummaryCopyWith<$Res> implements $AiRecommendationSummaryCopyWith<$Res> {
  factory _$AiRecommendationSummaryCopyWith(_AiRecommendationSummary value, $Res Function(_AiRecommendationSummary) _then) = __$AiRecommendationSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String category, String rationale, String approvalStatus
});




}
/// @nodoc
class __$AiRecommendationSummaryCopyWithImpl<$Res>
    implements _$AiRecommendationSummaryCopyWith<$Res> {
  __$AiRecommendationSummaryCopyWithImpl(this._self, this._then);

  final _AiRecommendationSummary _self;
  final $Res Function(_AiRecommendationSummary) _then;

/// Create a copy of AiRecommendationSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? category = null,Object? rationale = null,Object? approvalStatus = null,}) {
  return _then(_AiRecommendationSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,rationale: null == rationale ? _self.rationale : rationale // ignore: cast_nullable_to_non_nullable
as String,approvalStatus: null == approvalStatus ? _self.approvalStatus : approvalStatus // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ResearchReportSummary {

 String get id; String get title; String get type; DateTime get createdAt;
/// Create a copy of ResearchReportSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResearchReportSummaryCopyWith<ResearchReportSummary> get copyWith => _$ResearchReportSummaryCopyWithImpl<ResearchReportSummary>(this as ResearchReportSummary, _$identity);

  /// Serializes this ResearchReportSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResearchReportSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,type,createdAt);

@override
String toString() {
  return 'ResearchReportSummary(id: $id, title: $title, type: $type, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ResearchReportSummaryCopyWith<$Res>  {
  factory $ResearchReportSummaryCopyWith(ResearchReportSummary value, $Res Function(ResearchReportSummary) _then) = _$ResearchReportSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String title, String type, DateTime createdAt
});




}
/// @nodoc
class _$ResearchReportSummaryCopyWithImpl<$Res>
    implements $ResearchReportSummaryCopyWith<$Res> {
  _$ResearchReportSummaryCopyWithImpl(this._self, this._then);

  final ResearchReportSummary _self;
  final $Res Function(ResearchReportSummary) _then;

/// Create a copy of ResearchReportSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? type = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ResearchReportSummary].
extension ResearchReportSummaryPatterns on ResearchReportSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResearchReportSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResearchReportSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResearchReportSummary value)  $default,){
final _that = this;
switch (_that) {
case _ResearchReportSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResearchReportSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ResearchReportSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String type,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResearchReportSummary() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String type,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _ResearchReportSummary():
return $default(_that.id,_that.title,_that.type,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String type,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ResearchReportSummary() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResearchReportSummary implements ResearchReportSummary {
  const _ResearchReportSummary({required this.id, required this.title, required this.type, required this.createdAt});
  factory _ResearchReportSummary.fromJson(Map<String, dynamic> json) => _$ResearchReportSummaryFromJson(json);

@override final  String id;
@override final  String title;
@override final  String type;
@override final  DateTime createdAt;

/// Create a copy of ResearchReportSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResearchReportSummaryCopyWith<_ResearchReportSummary> get copyWith => __$ResearchReportSummaryCopyWithImpl<_ResearchReportSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResearchReportSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResearchReportSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,type,createdAt);

@override
String toString() {
  return 'ResearchReportSummary(id: $id, title: $title, type: $type, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ResearchReportSummaryCopyWith<$Res> implements $ResearchReportSummaryCopyWith<$Res> {
  factory _$ResearchReportSummaryCopyWith(_ResearchReportSummary value, $Res Function(_ResearchReportSummary) _then) = __$ResearchReportSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String type, DateTime createdAt
});




}
/// @nodoc
class __$ResearchReportSummaryCopyWithImpl<$Res>
    implements _$ResearchReportSummaryCopyWith<$Res> {
  __$ResearchReportSummaryCopyWithImpl(this._self, this._then);

  final _ResearchReportSummary _self;
  final $Res Function(_ResearchReportSummary) _then;

/// Create a copy of ResearchReportSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? type = null,Object? createdAt = null,}) {
  return _then(_ResearchReportSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
