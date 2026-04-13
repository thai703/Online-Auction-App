// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuctionModel {

 int get id; String get productName; String? get description; String? get imageUrl; String? get sellerName; String? get sellerEmail; String? get sellerPhone; int? get sellerId; String? get winnerName; int? get winnerId; double get startingPrice; double? get currentPrice; DateTime? get endTime; String get visibility; String get status; int get bidCount; List<BidModel> get bids;
/// Create a copy of AuctionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuctionModelCopyWith<AuctionModel> get copyWith => _$AuctionModelCopyWithImpl<AuctionModel>(this as AuctionModel, _$identity);

  /// Serializes this AuctionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuctionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.sellerName, sellerName) || other.sellerName == sellerName)&&(identical(other.sellerEmail, sellerEmail) || other.sellerEmail == sellerEmail)&&(identical(other.sellerPhone, sellerPhone) || other.sellerPhone == sellerPhone)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.winnerName, winnerName) || other.winnerName == winnerName)&&(identical(other.winnerId, winnerId) || other.winnerId == winnerId)&&(identical(other.startingPrice, startingPrice) || other.startingPrice == startingPrice)&&(identical(other.currentPrice, currentPrice) || other.currentPrice == currentPrice)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.status, status) || other.status == status)&&(identical(other.bidCount, bidCount) || other.bidCount == bidCount)&&const DeepCollectionEquality().equals(other.bids, bids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productName,description,imageUrl,sellerName,sellerEmail,sellerPhone,sellerId,winnerName,winnerId,startingPrice,currentPrice,endTime,visibility,status,bidCount,const DeepCollectionEquality().hash(bids));

@override
String toString() {
  return 'AuctionModel(id: $id, productName: $productName, description: $description, imageUrl: $imageUrl, sellerName: $sellerName, sellerEmail: $sellerEmail, sellerPhone: $sellerPhone, sellerId: $sellerId, winnerName: $winnerName, winnerId: $winnerId, startingPrice: $startingPrice, currentPrice: $currentPrice, endTime: $endTime, visibility: $visibility, status: $status, bidCount: $bidCount, bids: $bids)';
}


}

/// @nodoc
abstract mixin class $AuctionModelCopyWith<$Res>  {
  factory $AuctionModelCopyWith(AuctionModel value, $Res Function(AuctionModel) _then) = _$AuctionModelCopyWithImpl;
@useResult
$Res call({
 int id, String productName, String? description, String? imageUrl, String? sellerName, String? sellerEmail, String? sellerPhone, int? sellerId, String? winnerName, int? winnerId, double startingPrice, double? currentPrice, DateTime? endTime, String visibility, String status, int bidCount, List<BidModel> bids
});




}
/// @nodoc
class _$AuctionModelCopyWithImpl<$Res>
    implements $AuctionModelCopyWith<$Res> {
  _$AuctionModelCopyWithImpl(this._self, this._then);

  final AuctionModel _self;
  final $Res Function(AuctionModel) _then;

/// Create a copy of AuctionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? productName = null,Object? description = freezed,Object? imageUrl = freezed,Object? sellerName = freezed,Object? sellerEmail = freezed,Object? sellerPhone = freezed,Object? sellerId = freezed,Object? winnerName = freezed,Object? winnerId = freezed,Object? startingPrice = null,Object? currentPrice = freezed,Object? endTime = freezed,Object? visibility = null,Object? status = null,Object? bidCount = null,Object? bids = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,sellerName: freezed == sellerName ? _self.sellerName : sellerName // ignore: cast_nullable_to_non_nullable
as String?,sellerEmail: freezed == sellerEmail ? _self.sellerEmail : sellerEmail // ignore: cast_nullable_to_non_nullable
as String?,sellerPhone: freezed == sellerPhone ? _self.sellerPhone : sellerPhone // ignore: cast_nullable_to_non_nullable
as String?,sellerId: freezed == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as int?,winnerName: freezed == winnerName ? _self.winnerName : winnerName // ignore: cast_nullable_to_non_nullable
as String?,winnerId: freezed == winnerId ? _self.winnerId : winnerId // ignore: cast_nullable_to_non_nullable
as int?,startingPrice: null == startingPrice ? _self.startingPrice : startingPrice // ignore: cast_nullable_to_non_nullable
as double,currentPrice: freezed == currentPrice ? _self.currentPrice : currentPrice // ignore: cast_nullable_to_non_nullable
as double?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,bidCount: null == bidCount ? _self.bidCount : bidCount // ignore: cast_nullable_to_non_nullable
as int,bids: null == bids ? _self.bids : bids // ignore: cast_nullable_to_non_nullable
as List<BidModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuctionModel].
extension AuctionModelPatterns on AuctionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuctionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuctionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuctionModel value)  $default,){
final _that = this;
switch (_that) {
case _AuctionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuctionModel value)?  $default,){
final _that = this;
switch (_that) {
case _AuctionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String productName,  String? description,  String? imageUrl,  String? sellerName,  String? sellerEmail,  String? sellerPhone,  int? sellerId,  String? winnerName,  int? winnerId,  double startingPrice,  double? currentPrice,  DateTime? endTime,  String visibility,  String status,  int bidCount,  List<BidModel> bids)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuctionModel() when $default != null:
return $default(_that.id,_that.productName,_that.description,_that.imageUrl,_that.sellerName,_that.sellerEmail,_that.sellerPhone,_that.sellerId,_that.winnerName,_that.winnerId,_that.startingPrice,_that.currentPrice,_that.endTime,_that.visibility,_that.status,_that.bidCount,_that.bids);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String productName,  String? description,  String? imageUrl,  String? sellerName,  String? sellerEmail,  String? sellerPhone,  int? sellerId,  String? winnerName,  int? winnerId,  double startingPrice,  double? currentPrice,  DateTime? endTime,  String visibility,  String status,  int bidCount,  List<BidModel> bids)  $default,) {final _that = this;
switch (_that) {
case _AuctionModel():
return $default(_that.id,_that.productName,_that.description,_that.imageUrl,_that.sellerName,_that.sellerEmail,_that.sellerPhone,_that.sellerId,_that.winnerName,_that.winnerId,_that.startingPrice,_that.currentPrice,_that.endTime,_that.visibility,_that.status,_that.bidCount,_that.bids);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String productName,  String? description,  String? imageUrl,  String? sellerName,  String? sellerEmail,  String? sellerPhone,  int? sellerId,  String? winnerName,  int? winnerId,  double startingPrice,  double? currentPrice,  DateTime? endTime,  String visibility,  String status,  int bidCount,  List<BidModel> bids)?  $default,) {final _that = this;
switch (_that) {
case _AuctionModel() when $default != null:
return $default(_that.id,_that.productName,_that.description,_that.imageUrl,_that.sellerName,_that.sellerEmail,_that.sellerPhone,_that.sellerId,_that.winnerName,_that.winnerId,_that.startingPrice,_that.currentPrice,_that.endTime,_that.visibility,_that.status,_that.bidCount,_that.bids);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuctionModel extends AuctionModel {
  const _AuctionModel({required this.id, required this.productName, this.description, this.imageUrl, this.sellerName, this.sellerEmail, this.sellerPhone, this.sellerId, this.winnerName, this.winnerId, required this.startingPrice, this.currentPrice, this.endTime, this.visibility = 'PUBLIC', this.status = 'ACTIVE', this.bidCount = 0, final  List<BidModel> bids = const []}): _bids = bids,super._();
  factory _AuctionModel.fromJson(Map<String, dynamic> json) => _$AuctionModelFromJson(json);

@override final  int id;
@override final  String productName;
@override final  String? description;
@override final  String? imageUrl;
@override final  String? sellerName;
@override final  String? sellerEmail;
@override final  String? sellerPhone;
@override final  int? sellerId;
@override final  String? winnerName;
@override final  int? winnerId;
@override final  double startingPrice;
@override final  double? currentPrice;
@override final  DateTime? endTime;
@override@JsonKey() final  String visibility;
@override@JsonKey() final  String status;
@override@JsonKey() final  int bidCount;
 final  List<BidModel> _bids;
@override@JsonKey() List<BidModel> get bids {
  if (_bids is EqualUnmodifiableListView) return _bids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bids);
}


/// Create a copy of AuctionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuctionModelCopyWith<_AuctionModel> get copyWith => __$AuctionModelCopyWithImpl<_AuctionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuctionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuctionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.sellerName, sellerName) || other.sellerName == sellerName)&&(identical(other.sellerEmail, sellerEmail) || other.sellerEmail == sellerEmail)&&(identical(other.sellerPhone, sellerPhone) || other.sellerPhone == sellerPhone)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.winnerName, winnerName) || other.winnerName == winnerName)&&(identical(other.winnerId, winnerId) || other.winnerId == winnerId)&&(identical(other.startingPrice, startingPrice) || other.startingPrice == startingPrice)&&(identical(other.currentPrice, currentPrice) || other.currentPrice == currentPrice)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.status, status) || other.status == status)&&(identical(other.bidCount, bidCount) || other.bidCount == bidCount)&&const DeepCollectionEquality().equals(other._bids, _bids));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productName,description,imageUrl,sellerName,sellerEmail,sellerPhone,sellerId,winnerName,winnerId,startingPrice,currentPrice,endTime,visibility,status,bidCount,const DeepCollectionEquality().hash(_bids));

@override
String toString() {
  return 'AuctionModel(id: $id, productName: $productName, description: $description, imageUrl: $imageUrl, sellerName: $sellerName, sellerEmail: $sellerEmail, sellerPhone: $sellerPhone, sellerId: $sellerId, winnerName: $winnerName, winnerId: $winnerId, startingPrice: $startingPrice, currentPrice: $currentPrice, endTime: $endTime, visibility: $visibility, status: $status, bidCount: $bidCount, bids: $bids)';
}


}

/// @nodoc
abstract mixin class _$AuctionModelCopyWith<$Res> implements $AuctionModelCopyWith<$Res> {
  factory _$AuctionModelCopyWith(_AuctionModel value, $Res Function(_AuctionModel) _then) = __$AuctionModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String productName, String? description, String? imageUrl, String? sellerName, String? sellerEmail, String? sellerPhone, int? sellerId, String? winnerName, int? winnerId, double startingPrice, double? currentPrice, DateTime? endTime, String visibility, String status, int bidCount, List<BidModel> bids
});




}
/// @nodoc
class __$AuctionModelCopyWithImpl<$Res>
    implements _$AuctionModelCopyWith<$Res> {
  __$AuctionModelCopyWithImpl(this._self, this._then);

  final _AuctionModel _self;
  final $Res Function(_AuctionModel) _then;

/// Create a copy of AuctionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? productName = null,Object? description = freezed,Object? imageUrl = freezed,Object? sellerName = freezed,Object? sellerEmail = freezed,Object? sellerPhone = freezed,Object? sellerId = freezed,Object? winnerName = freezed,Object? winnerId = freezed,Object? startingPrice = null,Object? currentPrice = freezed,Object? endTime = freezed,Object? visibility = null,Object? status = null,Object? bidCount = null,Object? bids = null,}) {
  return _then(_AuctionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,sellerName: freezed == sellerName ? _self.sellerName : sellerName // ignore: cast_nullable_to_non_nullable
as String?,sellerEmail: freezed == sellerEmail ? _self.sellerEmail : sellerEmail // ignore: cast_nullable_to_non_nullable
as String?,sellerPhone: freezed == sellerPhone ? _self.sellerPhone : sellerPhone // ignore: cast_nullable_to_non_nullable
as String?,sellerId: freezed == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as int?,winnerName: freezed == winnerName ? _self.winnerName : winnerName // ignore: cast_nullable_to_non_nullable
as String?,winnerId: freezed == winnerId ? _self.winnerId : winnerId // ignore: cast_nullable_to_non_nullable
as int?,startingPrice: null == startingPrice ? _self.startingPrice : startingPrice // ignore: cast_nullable_to_non_nullable
as double,currentPrice: freezed == currentPrice ? _self.currentPrice : currentPrice // ignore: cast_nullable_to_non_nullable
as double?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,bidCount: null == bidCount ? _self.bidCount : bidCount // ignore: cast_nullable_to_non_nullable
as int,bids: null == bids ? _self._bids : bids // ignore: cast_nullable_to_non_nullable
as List<BidModel>,
  ));
}


}

// dart format on
