// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BusinessProfile {

 String? get id; String get businessName; String get businessCategory; List<String> get relatedNiches; String get description; List<String> get productsAndServices; String get targetAudience; String get targetLocation; List<String> get marketingObjectives; double? get monthlyBudget; String get budgetCurrency; List<String> get competitorHandles; String get brandTone; DateTime? get updatedAt;
/// Create a copy of BusinessProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessProfileCopyWith<BusinessProfile> get copyWith => _$BusinessProfileCopyWithImpl<BusinessProfile>(this as BusinessProfile, _$identity);

  /// Serializes this BusinessProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.businessCategory, businessCategory) || other.businessCategory == businessCategory)&&const DeepCollectionEquality().equals(other.relatedNiches, relatedNiches)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.productsAndServices, productsAndServices)&&(identical(other.targetAudience, targetAudience) || other.targetAudience == targetAudience)&&(identical(other.targetLocation, targetLocation) || other.targetLocation == targetLocation)&&const DeepCollectionEquality().equals(other.marketingObjectives, marketingObjectives)&&(identical(other.monthlyBudget, monthlyBudget) || other.monthlyBudget == monthlyBudget)&&(identical(other.budgetCurrency, budgetCurrency) || other.budgetCurrency == budgetCurrency)&&const DeepCollectionEquality().equals(other.competitorHandles, competitorHandles)&&(identical(other.brandTone, brandTone) || other.brandTone == brandTone)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,businessName,businessCategory,const DeepCollectionEquality().hash(relatedNiches),description,const DeepCollectionEquality().hash(productsAndServices),targetAudience,targetLocation,const DeepCollectionEquality().hash(marketingObjectives),monthlyBudget,budgetCurrency,const DeepCollectionEquality().hash(competitorHandles),brandTone,updatedAt);

@override
String toString() {
  return 'BusinessProfile(id: $id, businessName: $businessName, businessCategory: $businessCategory, relatedNiches: $relatedNiches, description: $description, productsAndServices: $productsAndServices, targetAudience: $targetAudience, targetLocation: $targetLocation, marketingObjectives: $marketingObjectives, monthlyBudget: $monthlyBudget, budgetCurrency: $budgetCurrency, competitorHandles: $competitorHandles, brandTone: $brandTone, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $BusinessProfileCopyWith<$Res>  {
  factory $BusinessProfileCopyWith(BusinessProfile value, $Res Function(BusinessProfile) _then) = _$BusinessProfileCopyWithImpl;
@useResult
$Res call({
 String? id, String businessName, String businessCategory, List<String> relatedNiches, String description, List<String> productsAndServices, String targetAudience, String targetLocation, List<String> marketingObjectives, double? monthlyBudget, String budgetCurrency, List<String> competitorHandles, String brandTone, DateTime? updatedAt
});




}
/// @nodoc
class _$BusinessProfileCopyWithImpl<$Res>
    implements $BusinessProfileCopyWith<$Res> {
  _$BusinessProfileCopyWithImpl(this._self, this._then);

  final BusinessProfile _self;
  final $Res Function(BusinessProfile) _then;

/// Create a copy of BusinessProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? businessName = null,Object? businessCategory = null,Object? relatedNiches = null,Object? description = null,Object? productsAndServices = null,Object? targetAudience = null,Object? targetLocation = null,Object? marketingObjectives = null,Object? monthlyBudget = freezed,Object? budgetCurrency = null,Object? competitorHandles = null,Object? brandTone = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,businessName: null == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String,businessCategory: null == businessCategory ? _self.businessCategory : businessCategory // ignore: cast_nullable_to_non_nullable
as String,relatedNiches: null == relatedNiches ? _self.relatedNiches : relatedNiches // ignore: cast_nullable_to_non_nullable
as List<String>,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,productsAndServices: null == productsAndServices ? _self.productsAndServices : productsAndServices // ignore: cast_nullable_to_non_nullable
as List<String>,targetAudience: null == targetAudience ? _self.targetAudience : targetAudience // ignore: cast_nullable_to_non_nullable
as String,targetLocation: null == targetLocation ? _self.targetLocation : targetLocation // ignore: cast_nullable_to_non_nullable
as String,marketingObjectives: null == marketingObjectives ? _self.marketingObjectives : marketingObjectives // ignore: cast_nullable_to_non_nullable
as List<String>,monthlyBudget: freezed == monthlyBudget ? _self.monthlyBudget : monthlyBudget // ignore: cast_nullable_to_non_nullable
as double?,budgetCurrency: null == budgetCurrency ? _self.budgetCurrency : budgetCurrency // ignore: cast_nullable_to_non_nullable
as String,competitorHandles: null == competitorHandles ? _self.competitorHandles : competitorHandles // ignore: cast_nullable_to_non_nullable
as List<String>,brandTone: null == brandTone ? _self.brandTone : brandTone // ignore: cast_nullable_to_non_nullable
as String,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessProfile].
extension BusinessProfilePatterns on BusinessProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessProfile value)  $default,){
final _that = this;
switch (_that) {
case _BusinessProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessProfile value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String businessName,  String businessCategory,  List<String> relatedNiches,  String description,  List<String> productsAndServices,  String targetAudience,  String targetLocation,  List<String> marketingObjectives,  double? monthlyBudget,  String budgetCurrency,  List<String> competitorHandles,  String brandTone,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessProfile() when $default != null:
return $default(_that.id,_that.businessName,_that.businessCategory,_that.relatedNiches,_that.description,_that.productsAndServices,_that.targetAudience,_that.targetLocation,_that.marketingObjectives,_that.monthlyBudget,_that.budgetCurrency,_that.competitorHandles,_that.brandTone,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String businessName,  String businessCategory,  List<String> relatedNiches,  String description,  List<String> productsAndServices,  String targetAudience,  String targetLocation,  List<String> marketingObjectives,  double? monthlyBudget,  String budgetCurrency,  List<String> competitorHandles,  String brandTone,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _BusinessProfile():
return $default(_that.id,_that.businessName,_that.businessCategory,_that.relatedNiches,_that.description,_that.productsAndServices,_that.targetAudience,_that.targetLocation,_that.marketingObjectives,_that.monthlyBudget,_that.budgetCurrency,_that.competitorHandles,_that.brandTone,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String businessName,  String businessCategory,  List<String> relatedNiches,  String description,  List<String> productsAndServices,  String targetAudience,  String targetLocation,  List<String> marketingObjectives,  double? monthlyBudget,  String budgetCurrency,  List<String> competitorHandles,  String brandTone,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _BusinessProfile() when $default != null:
return $default(_that.id,_that.businessName,_that.businessCategory,_that.relatedNiches,_that.description,_that.productsAndServices,_that.targetAudience,_that.targetLocation,_that.marketingObjectives,_that.monthlyBudget,_that.budgetCurrency,_that.competitorHandles,_that.brandTone,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BusinessProfile implements BusinessProfile {
  const _BusinessProfile({this.id, required this.businessName, required this.businessCategory, final  List<String> relatedNiches = const <String>[], required this.description, final  List<String> productsAndServices = const <String>[], required this.targetAudience, required this.targetLocation, final  List<String> marketingObjectives = const <String>[], this.monthlyBudget, this.budgetCurrency = 'USD', final  List<String> competitorHandles = const <String>[], required this.brandTone, this.updatedAt}): _relatedNiches = relatedNiches,_productsAndServices = productsAndServices,_marketingObjectives = marketingObjectives,_competitorHandles = competitorHandles;
  factory _BusinessProfile.fromJson(Map<String, dynamic> json) => _$BusinessProfileFromJson(json);

@override final  String? id;
@override final  String businessName;
@override final  String businessCategory;
 final  List<String> _relatedNiches;
@override@JsonKey() List<String> get relatedNiches {
  if (_relatedNiches is EqualUnmodifiableListView) return _relatedNiches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_relatedNiches);
}

@override final  String description;
 final  List<String> _productsAndServices;
@override@JsonKey() List<String> get productsAndServices {
  if (_productsAndServices is EqualUnmodifiableListView) return _productsAndServices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_productsAndServices);
}

@override final  String targetAudience;
@override final  String targetLocation;
 final  List<String> _marketingObjectives;
@override@JsonKey() List<String> get marketingObjectives {
  if (_marketingObjectives is EqualUnmodifiableListView) return _marketingObjectives;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_marketingObjectives);
}

@override final  double? monthlyBudget;
@override@JsonKey() final  String budgetCurrency;
 final  List<String> _competitorHandles;
@override@JsonKey() List<String> get competitorHandles {
  if (_competitorHandles is EqualUnmodifiableListView) return _competitorHandles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_competitorHandles);
}

@override final  String brandTone;
@override final  DateTime? updatedAt;

/// Create a copy of BusinessProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessProfileCopyWith<_BusinessProfile> get copyWith => __$BusinessProfileCopyWithImpl<_BusinessProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BusinessProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.businessCategory, businessCategory) || other.businessCategory == businessCategory)&&const DeepCollectionEquality().equals(other._relatedNiches, _relatedNiches)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._productsAndServices, _productsAndServices)&&(identical(other.targetAudience, targetAudience) || other.targetAudience == targetAudience)&&(identical(other.targetLocation, targetLocation) || other.targetLocation == targetLocation)&&const DeepCollectionEquality().equals(other._marketingObjectives, _marketingObjectives)&&(identical(other.monthlyBudget, monthlyBudget) || other.monthlyBudget == monthlyBudget)&&(identical(other.budgetCurrency, budgetCurrency) || other.budgetCurrency == budgetCurrency)&&const DeepCollectionEquality().equals(other._competitorHandles, _competitorHandles)&&(identical(other.brandTone, brandTone) || other.brandTone == brandTone)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,businessName,businessCategory,const DeepCollectionEquality().hash(_relatedNiches),description,const DeepCollectionEquality().hash(_productsAndServices),targetAudience,targetLocation,const DeepCollectionEquality().hash(_marketingObjectives),monthlyBudget,budgetCurrency,const DeepCollectionEquality().hash(_competitorHandles),brandTone,updatedAt);

@override
String toString() {
  return 'BusinessProfile(id: $id, businessName: $businessName, businessCategory: $businessCategory, relatedNiches: $relatedNiches, description: $description, productsAndServices: $productsAndServices, targetAudience: $targetAudience, targetLocation: $targetLocation, marketingObjectives: $marketingObjectives, monthlyBudget: $monthlyBudget, budgetCurrency: $budgetCurrency, competitorHandles: $competitorHandles, brandTone: $brandTone, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$BusinessProfileCopyWith<$Res> implements $BusinessProfileCopyWith<$Res> {
  factory _$BusinessProfileCopyWith(_BusinessProfile value, $Res Function(_BusinessProfile) _then) = __$BusinessProfileCopyWithImpl;
@override @useResult
$Res call({
 String? id, String businessName, String businessCategory, List<String> relatedNiches, String description, List<String> productsAndServices, String targetAudience, String targetLocation, List<String> marketingObjectives, double? monthlyBudget, String budgetCurrency, List<String> competitorHandles, String brandTone, DateTime? updatedAt
});




}
/// @nodoc
class __$BusinessProfileCopyWithImpl<$Res>
    implements _$BusinessProfileCopyWith<$Res> {
  __$BusinessProfileCopyWithImpl(this._self, this._then);

  final _BusinessProfile _self;
  final $Res Function(_BusinessProfile) _then;

/// Create a copy of BusinessProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? businessName = null,Object? businessCategory = null,Object? relatedNiches = null,Object? description = null,Object? productsAndServices = null,Object? targetAudience = null,Object? targetLocation = null,Object? marketingObjectives = null,Object? monthlyBudget = freezed,Object? budgetCurrency = null,Object? competitorHandles = null,Object? brandTone = null,Object? updatedAt = freezed,}) {
  return _then(_BusinessProfile(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,businessName: null == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String,businessCategory: null == businessCategory ? _self.businessCategory : businessCategory // ignore: cast_nullable_to_non_nullable
as String,relatedNiches: null == relatedNiches ? _self._relatedNiches : relatedNiches // ignore: cast_nullable_to_non_nullable
as List<String>,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,productsAndServices: null == productsAndServices ? _self._productsAndServices : productsAndServices // ignore: cast_nullable_to_non_nullable
as List<String>,targetAudience: null == targetAudience ? _self.targetAudience : targetAudience // ignore: cast_nullable_to_non_nullable
as String,targetLocation: null == targetLocation ? _self.targetLocation : targetLocation // ignore: cast_nullable_to_non_nullable
as String,marketingObjectives: null == marketingObjectives ? _self._marketingObjectives : marketingObjectives // ignore: cast_nullable_to_non_nullable
as List<String>,monthlyBudget: freezed == monthlyBudget ? _self.monthlyBudget : monthlyBudget // ignore: cast_nullable_to_non_nullable
as double?,budgetCurrency: null == budgetCurrency ? _self.budgetCurrency : budgetCurrency // ignore: cast_nullable_to_non_nullable
as String,competitorHandles: null == competitorHandles ? _self._competitorHandles : competitorHandles // ignore: cast_nullable_to_non_nullable
as List<String>,brandTone: null == brandTone ? _self.brandTone : brandTone // ignore: cast_nullable_to_non_nullable
as String,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
