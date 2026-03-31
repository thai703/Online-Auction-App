// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BuyerDashboardModel {

 int get participatingAuctions; int get highestBidderCount; int get wonCount; double get totalSpent; int get watched;
/// Create a copy of BuyerDashboardModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BuyerDashboardModelCopyWith<BuyerDashboardModel> get copyWith => _$BuyerDashboardModelCopyWithImpl<BuyerDashboardModel>(this as BuyerDashboardModel, _$identity);

  /// Serializes this BuyerDashboardModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BuyerDashboardModel&&(identical(other.participatingAuctions, participatingAuctions) || other.participatingAuctions == participatingAuctions)&&(identical(other.highestBidderCount, highestBidderCount) || other.highestBidderCount == highestBidderCount)&&(identical(other.wonCount, wonCount) || other.wonCount == wonCount)&&(identical(other.totalSpent, totalSpent) || other.totalSpent == totalSpent)&&(identical(other.watched, watched) || other.watched == watched));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,participatingAuctions,highestBidderCount,wonCount,totalSpent,watched);

@override
String toString() {
  return 'BuyerDashboardModel(participatingAuctions: $participatingAuctions, highestBidderCount: $highestBidderCount, wonCount: $wonCount, totalSpent: $totalSpent, watched: $watched)';
}


}

/// @nodoc
abstract mixin class $BuyerDashboardModelCopyWith<$Res>  {
  factory $BuyerDashboardModelCopyWith(BuyerDashboardModel value, $Res Function(BuyerDashboardModel) _then) = _$BuyerDashboardModelCopyWithImpl;
@useResult
$Res call({
 int participatingAuctions, int highestBidderCount, int wonCount, double totalSpent, int watched
});




}
/// @nodoc
class _$BuyerDashboardModelCopyWithImpl<$Res>
    implements $BuyerDashboardModelCopyWith<$Res> {
  _$BuyerDashboardModelCopyWithImpl(this._self, this._then);

  final BuyerDashboardModel _self;
  final $Res Function(BuyerDashboardModel) _then;

/// Create a copy of BuyerDashboardModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? participatingAuctions = null,Object? highestBidderCount = null,Object? wonCount = null,Object? totalSpent = null,Object? watched = null,}) {
  return _then(_self.copyWith(
participatingAuctions: null == participatingAuctions ? _self.participatingAuctions : participatingAuctions // ignore: cast_nullable_to_non_nullable
as int,highestBidderCount: null == highestBidderCount ? _self.highestBidderCount : highestBidderCount // ignore: cast_nullable_to_non_nullable
as int,wonCount: null == wonCount ? _self.wonCount : wonCount // ignore: cast_nullable_to_non_nullable
as int,totalSpent: null == totalSpent ? _self.totalSpent : totalSpent // ignore: cast_nullable_to_non_nullable
as double,watched: null == watched ? _self.watched : watched // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BuyerDashboardModel].
extension BuyerDashboardModelPatterns on BuyerDashboardModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BuyerDashboardModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BuyerDashboardModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BuyerDashboardModel value)  $default,){
final _that = this;
switch (_that) {
case _BuyerDashboardModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BuyerDashboardModel value)?  $default,){
final _that = this;
switch (_that) {
case _BuyerDashboardModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int participatingAuctions,  int highestBidderCount,  int wonCount,  double totalSpent,  int watched)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BuyerDashboardModel() when $default != null:
return $default(_that.participatingAuctions,_that.highestBidderCount,_that.wonCount,_that.totalSpent,_that.watched);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int participatingAuctions,  int highestBidderCount,  int wonCount,  double totalSpent,  int watched)  $default,) {final _that = this;
switch (_that) {
case _BuyerDashboardModel():
return $default(_that.participatingAuctions,_that.highestBidderCount,_that.wonCount,_that.totalSpent,_that.watched);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int participatingAuctions,  int highestBidderCount,  int wonCount,  double totalSpent,  int watched)?  $default,) {final _that = this;
switch (_that) {
case _BuyerDashboardModel() when $default != null:
return $default(_that.participatingAuctions,_that.highestBidderCount,_that.wonCount,_that.totalSpent,_that.watched);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BuyerDashboardModel implements BuyerDashboardModel {
  const _BuyerDashboardModel({this.participatingAuctions = 0, this.highestBidderCount = 0, this.wonCount = 0, this.totalSpent = 0.0, this.watched = 0});
  factory _BuyerDashboardModel.fromJson(Map<String, dynamic> json) => _$BuyerDashboardModelFromJson(json);

@override@JsonKey() final  int participatingAuctions;
@override@JsonKey() final  int highestBidderCount;
@override@JsonKey() final  int wonCount;
@override@JsonKey() final  double totalSpent;
@override@JsonKey() final  int watched;

/// Create a copy of BuyerDashboardModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BuyerDashboardModelCopyWith<_BuyerDashboardModel> get copyWith => __$BuyerDashboardModelCopyWithImpl<_BuyerDashboardModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BuyerDashboardModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BuyerDashboardModel&&(identical(other.participatingAuctions, participatingAuctions) || other.participatingAuctions == participatingAuctions)&&(identical(other.highestBidderCount, highestBidderCount) || other.highestBidderCount == highestBidderCount)&&(identical(other.wonCount, wonCount) || other.wonCount == wonCount)&&(identical(other.totalSpent, totalSpent) || other.totalSpent == totalSpent)&&(identical(other.watched, watched) || other.watched == watched));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,participatingAuctions,highestBidderCount,wonCount,totalSpent,watched);

@override
String toString() {
  return 'BuyerDashboardModel(participatingAuctions: $participatingAuctions, highestBidderCount: $highestBidderCount, wonCount: $wonCount, totalSpent: $totalSpent, watched: $watched)';
}


}

/// @nodoc
abstract mixin class _$BuyerDashboardModelCopyWith<$Res> implements $BuyerDashboardModelCopyWith<$Res> {
  factory _$BuyerDashboardModelCopyWith(_BuyerDashboardModel value, $Res Function(_BuyerDashboardModel) _then) = __$BuyerDashboardModelCopyWithImpl;
@override @useResult
$Res call({
 int participatingAuctions, int highestBidderCount, int wonCount, double totalSpent, int watched
});




}
/// @nodoc
class __$BuyerDashboardModelCopyWithImpl<$Res>
    implements _$BuyerDashboardModelCopyWith<$Res> {
  __$BuyerDashboardModelCopyWithImpl(this._self, this._then);

  final _BuyerDashboardModel _self;
  final $Res Function(_BuyerDashboardModel) _then;

/// Create a copy of BuyerDashboardModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? participatingAuctions = null,Object? highestBidderCount = null,Object? wonCount = null,Object? totalSpent = null,Object? watched = null,}) {
  return _then(_BuyerDashboardModel(
participatingAuctions: null == participatingAuctions ? _self.participatingAuctions : participatingAuctions // ignore: cast_nullable_to_non_nullable
as int,highestBidderCount: null == highestBidderCount ? _self.highestBidderCount : highestBidderCount // ignore: cast_nullable_to_non_nullable
as int,wonCount: null == wonCount ? _self.wonCount : wonCount // ignore: cast_nullable_to_non_nullable
as int,totalSpent: null == totalSpent ? _self.totalSpent : totalSpent // ignore: cast_nullable_to_non_nullable
as double,watched: null == watched ? _self.watched : watched // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SellerDashboardModel {

 int get activeAuctions; int get successfulAuctions; double get totalSales;
/// Create a copy of SellerDashboardModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SellerDashboardModelCopyWith<SellerDashboardModel> get copyWith => _$SellerDashboardModelCopyWithImpl<SellerDashboardModel>(this as SellerDashboardModel, _$identity);

  /// Serializes this SellerDashboardModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SellerDashboardModel&&(identical(other.activeAuctions, activeAuctions) || other.activeAuctions == activeAuctions)&&(identical(other.successfulAuctions, successfulAuctions) || other.successfulAuctions == successfulAuctions)&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,activeAuctions,successfulAuctions,totalSales);

@override
String toString() {
  return 'SellerDashboardModel(activeAuctions: $activeAuctions, successfulAuctions: $successfulAuctions, totalSales: $totalSales)';
}


}

/// @nodoc
abstract mixin class $SellerDashboardModelCopyWith<$Res>  {
  factory $SellerDashboardModelCopyWith(SellerDashboardModel value, $Res Function(SellerDashboardModel) _then) = _$SellerDashboardModelCopyWithImpl;
@useResult
$Res call({
 int activeAuctions, int successfulAuctions, double totalSales
});




}
/// @nodoc
class _$SellerDashboardModelCopyWithImpl<$Res>
    implements $SellerDashboardModelCopyWith<$Res> {
  _$SellerDashboardModelCopyWithImpl(this._self, this._then);

  final SellerDashboardModel _self;
  final $Res Function(SellerDashboardModel) _then;

/// Create a copy of SellerDashboardModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? activeAuctions = null,Object? successfulAuctions = null,Object? totalSales = null,}) {
  return _then(_self.copyWith(
activeAuctions: null == activeAuctions ? _self.activeAuctions : activeAuctions // ignore: cast_nullable_to_non_nullable
as int,successfulAuctions: null == successfulAuctions ? _self.successfulAuctions : successfulAuctions // ignore: cast_nullable_to_non_nullable
as int,totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SellerDashboardModel].
extension SellerDashboardModelPatterns on SellerDashboardModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SellerDashboardModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SellerDashboardModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SellerDashboardModel value)  $default,){
final _that = this;
switch (_that) {
case _SellerDashboardModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SellerDashboardModel value)?  $default,){
final _that = this;
switch (_that) {
case _SellerDashboardModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int activeAuctions,  int successfulAuctions,  double totalSales)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SellerDashboardModel() when $default != null:
return $default(_that.activeAuctions,_that.successfulAuctions,_that.totalSales);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int activeAuctions,  int successfulAuctions,  double totalSales)  $default,) {final _that = this;
switch (_that) {
case _SellerDashboardModel():
return $default(_that.activeAuctions,_that.successfulAuctions,_that.totalSales);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int activeAuctions,  int successfulAuctions,  double totalSales)?  $default,) {final _that = this;
switch (_that) {
case _SellerDashboardModel() when $default != null:
return $default(_that.activeAuctions,_that.successfulAuctions,_that.totalSales);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SellerDashboardModel implements SellerDashboardModel {
  const _SellerDashboardModel({this.activeAuctions = 0, this.successfulAuctions = 0, this.totalSales = 0.0});
  factory _SellerDashboardModel.fromJson(Map<String, dynamic> json) => _$SellerDashboardModelFromJson(json);

@override@JsonKey() final  int activeAuctions;
@override@JsonKey() final  int successfulAuctions;
@override@JsonKey() final  double totalSales;

/// Create a copy of SellerDashboardModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SellerDashboardModelCopyWith<_SellerDashboardModel> get copyWith => __$SellerDashboardModelCopyWithImpl<_SellerDashboardModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SellerDashboardModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SellerDashboardModel&&(identical(other.activeAuctions, activeAuctions) || other.activeAuctions == activeAuctions)&&(identical(other.successfulAuctions, successfulAuctions) || other.successfulAuctions == successfulAuctions)&&(identical(other.totalSales, totalSales) || other.totalSales == totalSales));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,activeAuctions,successfulAuctions,totalSales);

@override
String toString() {
  return 'SellerDashboardModel(activeAuctions: $activeAuctions, successfulAuctions: $successfulAuctions, totalSales: $totalSales)';
}


}

/// @nodoc
abstract mixin class _$SellerDashboardModelCopyWith<$Res> implements $SellerDashboardModelCopyWith<$Res> {
  factory _$SellerDashboardModelCopyWith(_SellerDashboardModel value, $Res Function(_SellerDashboardModel) _then) = __$SellerDashboardModelCopyWithImpl;
@override @useResult
$Res call({
 int activeAuctions, int successfulAuctions, double totalSales
});




}
/// @nodoc
class __$SellerDashboardModelCopyWithImpl<$Res>
    implements _$SellerDashboardModelCopyWith<$Res> {
  __$SellerDashboardModelCopyWithImpl(this._self, this._then);

  final _SellerDashboardModel _self;
  final $Res Function(_SellerDashboardModel) _then;

/// Create a copy of SellerDashboardModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? activeAuctions = null,Object? successfulAuctions = null,Object? totalSales = null,}) {
  return _then(_SellerDashboardModel(
activeAuctions: null == activeAuctions ? _self.activeAuctions : activeAuctions // ignore: cast_nullable_to_non_nullable
as int,successfulAuctions: null == successfulAuctions ? _self.successfulAuctions : successfulAuctions // ignore: cast_nullable_to_non_nullable
as int,totalSales: null == totalSales ? _self.totalSales : totalSales // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
