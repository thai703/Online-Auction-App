// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bid_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BidModel {

 int get id; double get amount; DateTime? get bidTime; int? get bidderId; String? get bidderName; int? get auctionId; String? get productName; String? get auctionStatus; String? get status;
/// Create a copy of BidModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BidModelCopyWith<BidModel> get copyWith => _$BidModelCopyWithImpl<BidModel>(this as BidModel, _$identity);

  /// Serializes this BidModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BidModel&&(identical(other.id, id) || other.id == id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.bidTime, bidTime) || other.bidTime == bidTime)&&(identical(other.bidderId, bidderId) || other.bidderId == bidderId)&&(identical(other.bidderName, bidderName) || other.bidderName == bidderName)&&(identical(other.auctionId, auctionId) || other.auctionId == auctionId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.auctionStatus, auctionStatus) || other.auctionStatus == auctionStatus)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,amount,bidTime,bidderId,bidderName,auctionId,productName,auctionStatus,status);

@override
String toString() {
  return 'BidModel(id: $id, amount: $amount, bidTime: $bidTime, bidderId: $bidderId, bidderName: $bidderName, auctionId: $auctionId, productName: $productName, auctionStatus: $auctionStatus, status: $status)';
}


}

/// @nodoc
abstract mixin class $BidModelCopyWith<$Res>  {
  factory $BidModelCopyWith(BidModel value, $Res Function(BidModel) _then) = _$BidModelCopyWithImpl;
@useResult
$Res call({
 int id, double amount, DateTime? bidTime, int? bidderId, String? bidderName, int? auctionId, String? productName, String? auctionStatus, String? status
});




}
/// @nodoc
class _$BidModelCopyWithImpl<$Res>
    implements $BidModelCopyWith<$Res> {
  _$BidModelCopyWithImpl(this._self, this._then);

  final BidModel _self;
  final $Res Function(BidModel) _then;

/// Create a copy of BidModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? amount = null,Object? bidTime = freezed,Object? bidderId = freezed,Object? bidderName = freezed,Object? auctionId = freezed,Object? productName = freezed,Object? auctionStatus = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,bidTime: freezed == bidTime ? _self.bidTime : bidTime // ignore: cast_nullable_to_non_nullable
as DateTime?,bidderId: freezed == bidderId ? _self.bidderId : bidderId // ignore: cast_nullable_to_non_nullable
as int?,bidderName: freezed == bidderName ? _self.bidderName : bidderName // ignore: cast_nullable_to_non_nullable
as String?,auctionId: freezed == auctionId ? _self.auctionId : auctionId // ignore: cast_nullable_to_non_nullable
as int?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,auctionStatus: freezed == auctionStatus ? _self.auctionStatus : auctionStatus // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BidModel].
extension BidModelPatterns on BidModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BidModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BidModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BidModel value)  $default,){
final _that = this;
switch (_that) {
case _BidModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BidModel value)?  $default,){
final _that = this;
switch (_that) {
case _BidModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  double amount,  DateTime? bidTime,  int? bidderId,  String? bidderName,  int? auctionId,  String? productName,  String? auctionStatus,  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BidModel() when $default != null:
return $default(_that.id,_that.amount,_that.bidTime,_that.bidderId,_that.bidderName,_that.auctionId,_that.productName,_that.auctionStatus,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  double amount,  DateTime? bidTime,  int? bidderId,  String? bidderName,  int? auctionId,  String? productName,  String? auctionStatus,  String? status)  $default,) {final _that = this;
switch (_that) {
case _BidModel():
return $default(_that.id,_that.amount,_that.bidTime,_that.bidderId,_that.bidderName,_that.auctionId,_that.productName,_that.auctionStatus,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  double amount,  DateTime? bidTime,  int? bidderId,  String? bidderName,  int? auctionId,  String? productName,  String? auctionStatus,  String? status)?  $default,) {final _that = this;
switch (_that) {
case _BidModel() when $default != null:
return $default(_that.id,_that.amount,_that.bidTime,_that.bidderId,_that.bidderName,_that.auctionId,_that.productName,_that.auctionStatus,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BidModel implements BidModel {
  const _BidModel({required this.id, required this.amount, this.bidTime, this.bidderId, this.bidderName, this.auctionId, this.productName, this.auctionStatus, this.status});
  factory _BidModel.fromJson(Map<String, dynamic> json) => _$BidModelFromJson(json);

@override final  int id;
@override final  double amount;
@override final  DateTime? bidTime;
@override final  int? bidderId;
@override final  String? bidderName;
@override final  int? auctionId;
@override final  String? productName;
@override final  String? auctionStatus;
@override final  String? status;

/// Create a copy of BidModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BidModelCopyWith<_BidModel> get copyWith => __$BidModelCopyWithImpl<_BidModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BidModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BidModel&&(identical(other.id, id) || other.id == id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.bidTime, bidTime) || other.bidTime == bidTime)&&(identical(other.bidderId, bidderId) || other.bidderId == bidderId)&&(identical(other.bidderName, bidderName) || other.bidderName == bidderName)&&(identical(other.auctionId, auctionId) || other.auctionId == auctionId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.auctionStatus, auctionStatus) || other.auctionStatus == auctionStatus)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,amount,bidTime,bidderId,bidderName,auctionId,productName,auctionStatus,status);

@override
String toString() {
  return 'BidModel(id: $id, amount: $amount, bidTime: $bidTime, bidderId: $bidderId, bidderName: $bidderName, auctionId: $auctionId, productName: $productName, auctionStatus: $auctionStatus, status: $status)';
}


}

/// @nodoc
abstract mixin class _$BidModelCopyWith<$Res> implements $BidModelCopyWith<$Res> {
  factory _$BidModelCopyWith(_BidModel value, $Res Function(_BidModel) _then) = __$BidModelCopyWithImpl;
@override @useResult
$Res call({
 int id, double amount, DateTime? bidTime, int? bidderId, String? bidderName, int? auctionId, String? productName, String? auctionStatus, String? status
});




}
/// @nodoc
class __$BidModelCopyWithImpl<$Res>
    implements _$BidModelCopyWith<$Res> {
  __$BidModelCopyWithImpl(this._self, this._then);

  final _BidModel _self;
  final $Res Function(_BidModel) _then;

/// Create a copy of BidModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? amount = null,Object? bidTime = freezed,Object? bidderId = freezed,Object? bidderName = freezed,Object? auctionId = freezed,Object? productName = freezed,Object? auctionStatus = freezed,Object? status = freezed,}) {
  return _then(_BidModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,bidTime: freezed == bidTime ? _self.bidTime : bidTime // ignore: cast_nullable_to_non_nullable
as DateTime?,bidderId: freezed == bidderId ? _self.bidderId : bidderId // ignore: cast_nullable_to_non_nullable
as int?,bidderName: freezed == bidderName ? _self.bidderName : bidderName // ignore: cast_nullable_to_non_nullable
as String?,auctionId: freezed == auctionId ? _self.auctionId : auctionId // ignore: cast_nullable_to_non_nullable
as int?,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,auctionStatus: freezed == auctionStatus ? _self.auctionStatus : auctionStatus // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
