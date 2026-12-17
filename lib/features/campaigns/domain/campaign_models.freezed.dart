// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Campaign {

 String get id; String get name; String get objective; String get targetAudience; String get targetProductOrService; DateTime get startDate; DateTime get endDate; double get budget; String get currency; String get contentStrategySummary; CampaignStatus get status; List<String> get recommendedFormats; String? get suggestedPostingFrequency; String? get audienceTargetingStrategy; String? get budgetAllocationNote; List<String> get performanceIndicators;// Explicitly separated AI Estimates vs Actual Performance
 String? get aiEstimatedOutcome; String? get actualPerformanceSummary;
/// Create a copy of Campaign
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CampaignCopyWith<Campaign> get copyWith => _$CampaignCopyWithImpl<Campaign>(this as Campaign, _$identity);

  /// Serializes this Campaign to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Campaign&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.objective, objective) || other.objective == objective)&&(identical(other.targetAudience, targetAudience) || other.targetAudience == targetAudience)&&(identical(other.targetProductOrService, targetProductOrService) || other.targetProductOrService == targetProductOrService)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.budget, budget) || other.budget == budget)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.contentStrategySummary, contentStrategySummary) || other.contentStrategySummary == contentStrategySummary)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.recommendedFormats, recommendedFormats)&&(identical(other.suggestedPostingFrequency, suggestedPostingFrequency) || other.suggestedPostingFrequency == suggestedPostingFrequency)&&(identical(other.audienceTargetingStrategy, audienceTargetingStrategy) || other.audienceTargetingStrategy == audienceTargetingStrategy)&&(identical(other.budgetAllocationNote, budgetAllocationNote) || other.budgetAllocationNote == budgetAllocationNote)&&const DeepCollectionEquality().equals(other.performanceIndicators, performanceIndicators)&&(identical(other.aiEstimatedOutcome, aiEstimatedOutcome) || other.aiEstimatedOutcome == aiEstimatedOutcome)&&(identical(other.actualPerformanceSummary, actualPerformanceSummary) || other.actualPerformanceSummary == actualPerformanceSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,objective,targetAudience,targetProductOrService,startDate,endDate,budget,currency,contentStrategySummary,status,const DeepCollectionEquality().hash(recommendedFormats),suggestedPostingFrequency,audienceTargetingStrategy,budgetAllocationNote,const DeepCollectionEquality().hash(performanceIndicators),aiEstimatedOutcome,actualPerformanceSummary);

@override
String toString() {
  return 'Campaign(id: $id, name: $name, objective: $objective, targetAudience: $targetAudience, targetProductOrService: $targetProductOrService, startDate: $startDate, endDate: $endDate, budget: $budget, currency: $currency, contentStrategySummary: $contentStrategySummary, status: $status, recommendedFormats: $recommendedFormats, suggestedPostingFrequency: $suggestedPostingFrequency, audienceTargetingStrategy: $audienceTargetingStrategy, budgetAllocationNote: $budgetAllocationNote, performanceIndicators: $performanceIndicators, aiEstimatedOutcome: $aiEstimatedOutcome, actualPerformanceSummary: $actualPerformanceSummary)';
}


}

/// @nodoc
abstract mixin class $CampaignCopyWith<$Res>  {
  factory $CampaignCopyWith(Campaign value, $Res Function(Campaign) _then) = _$CampaignCopyWithImpl;
@useResult
$Res call({
 String id, String name, String objective, String targetAudience, String targetProductOrService, DateTime startDate, DateTime endDate, double budget, String currency, String contentStrategySummary, CampaignStatus status, List<String> recommendedFormats, String? suggestedPostingFrequency, String? audienceTargetingStrategy, String? budgetAllocationNote, List<String> performanceIndicators, String? aiEstimatedOutcome, String? actualPerformanceSummary
});




}
/// @nodoc
class _$CampaignCopyWithImpl<$Res>
    implements $CampaignCopyWith<$Res> {
  _$CampaignCopyWithImpl(this._self, this._then);

  final Campaign _self;
  final $Res Function(Campaign) _then;

/// Create a copy of Campaign
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? objective = null,Object? targetAudience = null,Object? targetProductOrService = null,Object? startDate = null,Object? endDate = null,Object? budget = null,Object? currency = null,Object? contentStrategySummary = null,Object? status = null,Object? recommendedFormats = null,Object? suggestedPostingFrequency = freezed,Object? audienceTargetingStrategy = freezed,Object? budgetAllocationNote = freezed,Object? performanceIndicators = null,Object? aiEstimatedOutcome = freezed,Object? actualPerformanceSummary = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,targetAudience: null == targetAudience ? _self.targetAudience : targetAudience // ignore: cast_nullable_to_non_nullable
as String,targetProductOrService: null == targetProductOrService ? _self.targetProductOrService : targetProductOrService // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,budget: null == budget ? _self.budget : budget // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,contentStrategySummary: null == contentStrategySummary ? _self.contentStrategySummary : contentStrategySummary // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CampaignStatus,recommendedFormats: null == recommendedFormats ? _self.recommendedFormats : recommendedFormats // ignore: cast_nullable_to_non_nullable
as List<String>,suggestedPostingFrequency: freezed == suggestedPostingFrequency ? _self.suggestedPostingFrequency : suggestedPostingFrequency // ignore: cast_nullable_to_non_nullable
as String?,audienceTargetingStrategy: freezed == audienceTargetingStrategy ? _self.audienceTargetingStrategy : audienceTargetingStrategy // ignore: cast_nullable_to_non_nullable
as String?,budgetAllocationNote: freezed == budgetAllocationNote ? _self.budgetAllocationNote : budgetAllocationNote // ignore: cast_nullable_to_non_nullable
as String?,performanceIndicators: null == performanceIndicators ? _self.performanceIndicators : performanceIndicators // ignore: cast_nullable_to_non_nullable
as List<String>,aiEstimatedOutcome: freezed == aiEstimatedOutcome ? _self.aiEstimatedOutcome : aiEstimatedOutcome // ignore: cast_nullable_to_non_nullable
as String?,actualPerformanceSummary: freezed == actualPerformanceSummary ? _self.actualPerformanceSummary : actualPerformanceSummary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Campaign].
extension CampaignPatterns on Campaign {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Campaign value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Campaign() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Campaign value)  $default,){
final _that = this;
switch (_that) {
case _Campaign():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Campaign value)?  $default,){
final _that = this;
switch (_that) {
case _Campaign() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String objective,  String targetAudience,  String targetProductOrService,  DateTime startDate,  DateTime endDate,  double budget,  String currency,  String contentStrategySummary,  CampaignStatus status,  List<String> recommendedFormats,  String? suggestedPostingFrequency,  String? audienceTargetingStrategy,  String? budgetAllocationNote,  List<String> performanceIndicators,  String? aiEstimatedOutcome,  String? actualPerformanceSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Campaign() when $default != null:
return $default(_that.id,_that.name,_that.objective,_that.targetAudience,_that.targetProductOrService,_that.startDate,_that.endDate,_that.budget,_that.currency,_that.contentStrategySummary,_that.status,_that.recommendedFormats,_that.suggestedPostingFrequency,_that.audienceTargetingStrategy,_that.budgetAllocationNote,_that.performanceIndicators,_that.aiEstimatedOutcome,_that.actualPerformanceSummary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String objective,  String targetAudience,  String targetProductOrService,  DateTime startDate,  DateTime endDate,  double budget,  String currency,  String contentStrategySummary,  CampaignStatus status,  List<String> recommendedFormats,  String? suggestedPostingFrequency,  String? audienceTargetingStrategy,  String? budgetAllocationNote,  List<String> performanceIndicators,  String? aiEstimatedOutcome,  String? actualPerformanceSummary)  $default,) {final _that = this;
switch (_that) {
case _Campaign():
return $default(_that.id,_that.name,_that.objective,_that.targetAudience,_that.targetProductOrService,_that.startDate,_that.endDate,_that.budget,_that.currency,_that.contentStrategySummary,_that.status,_that.recommendedFormats,_that.suggestedPostingFrequency,_that.audienceTargetingStrategy,_that.budgetAllocationNote,_that.performanceIndicators,_that.aiEstimatedOutcome,_that.actualPerformanceSummary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String objective,  String targetAudience,  String targetProductOrService,  DateTime startDate,  DateTime endDate,  double budget,  String currency,  String contentStrategySummary,  CampaignStatus status,  List<String> recommendedFormats,  String? suggestedPostingFrequency,  String? audienceTargetingStrategy,  String? budgetAllocationNote,  List<String> performanceIndicators,  String? aiEstimatedOutcome,  String? actualPerformanceSummary)?  $default,) {final _that = this;
switch (_that) {
case _Campaign() when $default != null:
return $default(_that.id,_that.name,_that.objective,_that.targetAudience,_that.targetProductOrService,_that.startDate,_that.endDate,_that.budget,_that.currency,_that.contentStrategySummary,_that.status,_that.recommendedFormats,_that.suggestedPostingFrequency,_that.audienceTargetingStrategy,_that.budgetAllocationNote,_that.performanceIndicators,_that.aiEstimatedOutcome,_that.actualPerformanceSummary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Campaign implements Campaign {
  const _Campaign({required this.id, required this.name, required this.objective, required this.targetAudience, required this.targetProductOrService, required this.startDate, required this.endDate, required this.budget, this.currency = 'USD', required this.contentStrategySummary, required this.status, final  List<String> recommendedFormats = const <String>[], this.suggestedPostingFrequency, this.audienceTargetingStrategy, this.budgetAllocationNote, final  List<String> performanceIndicators = const <String>[], this.aiEstimatedOutcome, this.actualPerformanceSummary}): _recommendedFormats = recommendedFormats,_performanceIndicators = performanceIndicators;
  factory _Campaign.fromJson(Map<String, dynamic> json) => _$CampaignFromJson(json);

@override final  String id;
@override final  String name;
@override final  String objective;
@override final  String targetAudience;
@override final  String targetProductOrService;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override final  double budget;
@override@JsonKey() final  String currency;
@override final  String contentStrategySummary;
@override final  CampaignStatus status;
 final  List<String> _recommendedFormats;
@override@JsonKey() List<String> get recommendedFormats {
  if (_recommendedFormats is EqualUnmodifiableListView) return _recommendedFormats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recommendedFormats);
}

@override final  String? suggestedPostingFrequency;
@override final  String? audienceTargetingStrategy;
@override final  String? budgetAllocationNote;
 final  List<String> _performanceIndicators;
@override@JsonKey() List<String> get performanceIndicators {
  if (_performanceIndicators is EqualUnmodifiableListView) return _performanceIndicators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_performanceIndicators);
}

// Explicitly separated AI Estimates vs Actual Performance
@override final  String? aiEstimatedOutcome;
@override final  String? actualPerformanceSummary;

/// Create a copy of Campaign
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CampaignCopyWith<_Campaign> get copyWith => __$CampaignCopyWithImpl<_Campaign>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CampaignToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Campaign&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.objective, objective) || other.objective == objective)&&(identical(other.targetAudience, targetAudience) || other.targetAudience == targetAudience)&&(identical(other.targetProductOrService, targetProductOrService) || other.targetProductOrService == targetProductOrService)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.budget, budget) || other.budget == budget)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.contentStrategySummary, contentStrategySummary) || other.contentStrategySummary == contentStrategySummary)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._recommendedFormats, _recommendedFormats)&&(identical(other.suggestedPostingFrequency, suggestedPostingFrequency) || other.suggestedPostingFrequency == suggestedPostingFrequency)&&(identical(other.audienceTargetingStrategy, audienceTargetingStrategy) || other.audienceTargetingStrategy == audienceTargetingStrategy)&&(identical(other.budgetAllocationNote, budgetAllocationNote) || other.budgetAllocationNote == budgetAllocationNote)&&const DeepCollectionEquality().equals(other._performanceIndicators, _performanceIndicators)&&(identical(other.aiEstimatedOutcome, aiEstimatedOutcome) || other.aiEstimatedOutcome == aiEstimatedOutcome)&&(identical(other.actualPerformanceSummary, actualPerformanceSummary) || other.actualPerformanceSummary == actualPerformanceSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,objective,targetAudience,targetProductOrService,startDate,endDate,budget,currency,contentStrategySummary,status,const DeepCollectionEquality().hash(_recommendedFormats),suggestedPostingFrequency,audienceTargetingStrategy,budgetAllocationNote,const DeepCollectionEquality().hash(_performanceIndicators),aiEstimatedOutcome,actualPerformanceSummary);

@override
String toString() {
  return 'Campaign(id: $id, name: $name, objective: $objective, targetAudience: $targetAudience, targetProductOrService: $targetProductOrService, startDate: $startDate, endDate: $endDate, budget: $budget, currency: $currency, contentStrategySummary: $contentStrategySummary, status: $status, recommendedFormats: $recommendedFormats, suggestedPostingFrequency: $suggestedPostingFrequency, audienceTargetingStrategy: $audienceTargetingStrategy, budgetAllocationNote: $budgetAllocationNote, performanceIndicators: $performanceIndicators, aiEstimatedOutcome: $aiEstimatedOutcome, actualPerformanceSummary: $actualPerformanceSummary)';
}


}

/// @nodoc
abstract mixin class _$CampaignCopyWith<$Res> implements $CampaignCopyWith<$Res> {
  factory _$CampaignCopyWith(_Campaign value, $Res Function(_Campaign) _then) = __$CampaignCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String objective, String targetAudience, String targetProductOrService, DateTime startDate, DateTime endDate, double budget, String currency, String contentStrategySummary, CampaignStatus status, List<String> recommendedFormats, String? suggestedPostingFrequency, String? audienceTargetingStrategy, String? budgetAllocationNote, List<String> performanceIndicators, String? aiEstimatedOutcome, String? actualPerformanceSummary
});




}
/// @nodoc
class __$CampaignCopyWithImpl<$Res>
    implements _$CampaignCopyWith<$Res> {
  __$CampaignCopyWithImpl(this._self, this._then);

  final _Campaign _self;
  final $Res Function(_Campaign) _then;

/// Create a copy of Campaign
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? objective = null,Object? targetAudience = null,Object? targetProductOrService = null,Object? startDate = null,Object? endDate = null,Object? budget = null,Object? currency = null,Object? contentStrategySummary = null,Object? status = null,Object? recommendedFormats = null,Object? suggestedPostingFrequency = freezed,Object? audienceTargetingStrategy = freezed,Object? budgetAllocationNote = freezed,Object? performanceIndicators = null,Object? aiEstimatedOutcome = freezed,Object? actualPerformanceSummary = freezed,}) {
  return _then(_Campaign(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,targetAudience: null == targetAudience ? _self.targetAudience : targetAudience // ignore: cast_nullable_to_non_nullable
as String,targetProductOrService: null == targetProductOrService ? _self.targetProductOrService : targetProductOrService // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,budget: null == budget ? _self.budget : budget // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,contentStrategySummary: null == contentStrategySummary ? _self.contentStrategySummary : contentStrategySummary // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CampaignStatus,recommendedFormats: null == recommendedFormats ? _self._recommendedFormats : recommendedFormats // ignore: cast_nullable_to_non_nullable
as List<String>,suggestedPostingFrequency: freezed == suggestedPostingFrequency ? _self.suggestedPostingFrequency : suggestedPostingFrequency // ignore: cast_nullable_to_non_nullable
as String?,audienceTargetingStrategy: freezed == audienceTargetingStrategy ? _self.audienceTargetingStrategy : audienceTargetingStrategy // ignore: cast_nullable_to_non_nullable
as String?,budgetAllocationNote: freezed == budgetAllocationNote ? _self.budgetAllocationNote : budgetAllocationNote // ignore: cast_nullable_to_non_nullable
as String?,performanceIndicators: null == performanceIndicators ? _self._performanceIndicators : performanceIndicators // ignore: cast_nullable_to_non_nullable
as List<String>,aiEstimatedOutcome: freezed == aiEstimatedOutcome ? _self.aiEstimatedOutcome : aiEstimatedOutcome // ignore: cast_nullable_to_non_nullable
as String?,actualPerformanceSummary: freezed == actualPerformanceSummary ? _self.actualPerformanceSummary : actualPerformanceSummary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
