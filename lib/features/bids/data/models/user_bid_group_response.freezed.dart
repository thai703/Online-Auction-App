// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_bid_group_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserBidGroupResponse {

 int get auctionId; String? get productName; String? get auctionStatus; double get highestBid; DateTime? get latestBidTime; List<BidModel> get bidHistory;
/// Create a copy of UserBidGroupResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserBidGroupResponseCopyWith<UserBidGroupResponse> get copyWith => _$UserBidGroupResponseCopyWithImpl<UserBidGroupResponse>(this as UserBidGroupResponse, _$identity);

  /// Serializes this UserBidGroupResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserBidGroupResponse&&(identical(other.auctionId, auctionId) || other.auctionId == auctionId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.auctionStatus, auctionStatus) || other.auctionStatus == auctionStatus)&&(identical(other.highestBid, highestBid) || other.highestBid == highestBid)&&(identical(other.latestBidTime, latestBidTime) || other.latestBidTime == latestBidTime)&&const DeepCollectionEquality().equals(other.bidHistory, bidHistory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,auctionId,productName,auctionStatus,highestBid,latestBidTime,const DeepCollectionEquality().hash(bidHistory));

@override
String toString() {
  return 'UserBidGroupResponse(auctionId: $auctionId, productName: $productName, auctionStatus: $auctionStatus, highestBid: $highestBid, latestBidTime: $latestBidTime, bidHistory: $bidHistory)';
}


}

/// @nodoc
abstract mixin class $UserBidGroupResponseCopyWith<$Res>  {
  factory $UserBidGroupResponseCopyWith(UserBidGroupResponse value, $Res Function(UserBidGroupResponse) _then) = _$UserBidGroupResponseCopyWithImpl;
@useResult
$Res call({
 int auctionId, String? productName, String? auctionStatus, double highestBid, DateTime? latestBidTime, List<BidModel> bidHistory
});




}
/// @nodoc
class _$UserBidGroupResponseCopyWithImpl<$Res>
    implements $UserBidGroupResponseCopyWith<$Res> {
  _$UserBidGroupResponseCopyWithImpl(this._self, this._then);

  final UserBidGroupResponse _self;
  final $Res Function(UserBidGroupResponse) _then;

/// Create a copy of UserBidGroupResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? auctionId = null,Object? productName = freezed,Object? auctionStatus = freezed,Object? highestBid = null,Object? latestBidTime = freezed,Object? bidHistory = null,}) {
  return _then(_self.copyWith(
auctionId: null == auctionId ? _self.auctionId : auctionId // ignore: cast_nullable_to_non_nullable
as int,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,auctionStatus: freezed == auctionStatus ? _self.auctionStatus : auctionStatus // ignore: cast_nullable_to_non_nullable
as String?,highestBid: null == highestBid ? _self.highestBid : highestBid // ignore: cast_nullable_to_non_nullable
as double,latestBidTime: freezed == latestBidTime ? _self.latestBidTime : latestBidTime // ignore: cast_nullable_to_non_nullable
as DateTime?,bidHistory: null == bidHistory ? _self.bidHistory : bidHistory // ignore: cast_nullable_to_non_nullable
as List<BidModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [UserBidGroupResponse].
extension UserBidGroupResponsePatterns on UserBidGroupResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserBidGroupResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserBidGroupResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserBidGroupResponse value)  $default,){
final _that = this;
switch (_that) {
case _UserBidGroupResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserBidGroupResponse value)?  $default,){
final _that = this;
switch (_that) {
case _UserBidGroupResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int auctionId,  String? productName,  String? auctionStatus,  double highestBid,  DateTime? latestBidTime,  List<BidModel> bidHistory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserBidGroupResponse() when $default != null:
return $default(_that.auctionId,_that.productName,_that.auctionStatus,_that.highestBid,_that.latestBidTime,_that.bidHistory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int auctionId,  String? productName,  String? auctionStatus,  double highestBid,  DateTime? latestBidTime,  List<BidModel> bidHistory)  $default,) {final _that = this;
switch (_that) {
case _UserBidGroupResponse():
return $default(_that.auctionId,_that.productName,_that.auctionStatus,_that.highestBid,_that.latestBidTime,_that.bidHistory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int auctionId,  String? productName,  String? auctionStatus,  double highestBid,  DateTime? latestBidTime,  List<BidModel> bidHistory)?  $default,) {final _that = this;
switch (_that) {
case _UserBidGroupResponse() when $default != null:
return $default(_that.auctionId,_that.productName,_that.auctionStatus,_that.highestBid,_that.latestBidTime,_that.bidHistory);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserBidGroupResponse implements UserBidGroupResponse {
  const _UserBidGroupResponse({required this.auctionId, this.productName, this.auctionStatus, required this.highestBid, this.latestBidTime, final  List<BidModel> bidHistory = const []}): _bidHistory = bidHistory;
  factory _UserBidGroupResponse.fromJson(Map<String, dynamic> json) => _$UserBidGroupResponseFromJson(json);

@override final  int auctionId;
@override final  String? productName;
@override final  String? auctionStatus;
@override final  double highestBid;
@override final  DateTime? latestBidTime;
 final  List<BidModel> _bidHistory;
@override@JsonKey() List<BidModel> get bidHistory {
  if (_bidHistory is EqualUnmodifiableListView) return _bidHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bidHistory);
}


/// Create a copy of UserBidGroupResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserBidGroupResponseCopyWith<_UserBidGroupResponse> get copyWith => __$UserBidGroupResponseCopyWithImpl<_UserBidGroupResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserBidGroupResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserBidGroupResponse&&(identical(other.auctionId, auctionId) || other.auctionId == auctionId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.auctionStatus, auctionStatus) || other.auctionStatus == auctionStatus)&&(identical(other.highestBid, highestBid) || other.highestBid == highestBid)&&(identical(other.latestBidTime, latestBidTime) || other.latestBidTime == latestBidTime)&&const DeepCollectionEquality().equals(other._bidHistory, _bidHistory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,auctionId,productName,auctionStatus,highestBid,latestBidTime,const DeepCollectionEquality().hash(_bidHistory));

@override
String toString() {
  return 'UserBidGroupResponse(auctionId: $auctionId, productName: $productName, auctionStatus: $auctionStatus, highestBid: $highestBid, latestBidTime: $latestBidTime, bidHistory: $bidHistory)';
}


}

/// @nodoc
abstract mixin class _$UserBidGroupResponseCopyWith<$Res> implements $UserBidGroupResponseCopyWith<$Res> {
  factory _$UserBidGroupResponseCopyWith(_UserBidGroupResponse value, $Res Function(_UserBidGroupResponse) _then) = __$UserBidGroupResponseCopyWithImpl;
@override @useResult
$Res call({
 int auctionId, String? productName, String? auctionStatus, double highestBid, DateTime? latestBidTime, List<BidModel> bidHistory
});




}
/// @nodoc
class __$UserBidGroupResponseCopyWithImpl<$Res>
    implements _$UserBidGroupResponseCopyWith<$Res> {
  __$UserBidGroupResponseCopyWithImpl(this._self, this._then);

  final _UserBidGroupResponse _self;
  final $Res Function(_UserBidGroupResponse) _then;

/// Create a copy of UserBidGroupResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? auctionId = null,Object? productName = freezed,Object? auctionStatus = freezed,Object? highestBid = null,Object? latestBidTime = freezed,Object? bidHistory = null,}) {
  return _then(_UserBidGroupResponse(
auctionId: null == auctionId ? _self.auctionId : auctionId // ignore: cast_nullable_to_non_nullable
as int,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,auctionStatus: freezed == auctionStatus ? _self.auctionStatus : auctionStatus // ignore: cast_nullable_to_non_nullable
as String?,highestBid: null == highestBid ? _self.highestBid : highestBid // ignore: cast_nullable_to_non_nullable
as double,latestBidTime: freezed == latestBidTime ? _self.latestBidTime : latestBidTime // ignore: cast_nullable_to_non_nullable
as DateTime?,bidHistory: null == bidHistory ? _self._bidHistory : bidHistory // ignore: cast_nullable_to_non_nullable
as List<BidModel>,
  ));
}


}

// dart format on
