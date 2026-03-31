// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bid_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BidRequest {

 int get auctionId; double get amount;
/// Create a copy of BidRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BidRequestCopyWith<BidRequest> get copyWith => _$BidRequestCopyWithImpl<BidRequest>(this as BidRequest, _$identity);

  /// Serializes this BidRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BidRequest&&(identical(other.auctionId, auctionId) || other.auctionId == auctionId)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,auctionId,amount);

@override
String toString() {
  return 'BidRequest(auctionId: $auctionId, amount: $amount)';
}


}

/// @nodoc
abstract mixin class $BidRequestCopyWith<$Res>  {
  factory $BidRequestCopyWith(BidRequest value, $Res Function(BidRequest) _then) = _$BidRequestCopyWithImpl;
@useResult
$Res call({
 int auctionId, double amount
});




}
/// @nodoc
class _$BidRequestCopyWithImpl<$Res>
    implements $BidRequestCopyWith<$Res> {
  _$BidRequestCopyWithImpl(this._self, this._then);

  final BidRequest _self;
  final $Res Function(BidRequest) _then;

/// Create a copy of BidRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? auctionId = null,Object? amount = null,}) {
  return _then(_self.copyWith(
auctionId: null == auctionId ? _self.auctionId : auctionId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [BidRequest].
extension BidRequestPatterns on BidRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BidRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BidRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BidRequest value)  $default,){
final _that = this;
switch (_that) {
case _BidRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BidRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BidRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int auctionId,  double amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BidRequest() when $default != null:
return $default(_that.auctionId,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int auctionId,  double amount)  $default,) {final _that = this;
switch (_that) {
case _BidRequest():
return $default(_that.auctionId,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int auctionId,  double amount)?  $default,) {final _that = this;
switch (_that) {
case _BidRequest() when $default != null:
return $default(_that.auctionId,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BidRequest implements BidRequest {
  const _BidRequest({required this.auctionId, required this.amount});
  factory _BidRequest.fromJson(Map<String, dynamic> json) => _$BidRequestFromJson(json);

@override final  int auctionId;
@override final  double amount;

/// Create a copy of BidRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BidRequestCopyWith<_BidRequest> get copyWith => __$BidRequestCopyWithImpl<_BidRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BidRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BidRequest&&(identical(other.auctionId, auctionId) || other.auctionId == auctionId)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,auctionId,amount);

@override
String toString() {
  return 'BidRequest(auctionId: $auctionId, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$BidRequestCopyWith<$Res> implements $BidRequestCopyWith<$Res> {
  factory _$BidRequestCopyWith(_BidRequest value, $Res Function(_BidRequest) _then) = __$BidRequestCopyWithImpl;
@override @useResult
$Res call({
 int auctionId, double amount
});




}
/// @nodoc
class __$BidRequestCopyWithImpl<$Res>
    implements _$BidRequestCopyWith<$Res> {
  __$BidRequestCopyWithImpl(this._self, this._then);

  final _BidRequest _self;
  final $Res Function(_BidRequest) _then;

/// Create a copy of BidRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? auctionId = null,Object? amount = null,}) {
  return _then(_BidRequest(
auctionId: null == auctionId ? _self.auctionId : auctionId // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
