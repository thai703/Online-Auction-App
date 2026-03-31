// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auction_transaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuctionTransaction {

 int get id; String get itemName; String? get itemDescription; double get price; String get status; DateTime? get transactionDate; int get auctionId; int? get buyerId; String? get buyerName; String? get buyerEmail; int? get sellerId; String? get sellerName; String? get sellerEmail;
/// Create a copy of AuctionTransaction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuctionTransactionCopyWith<AuctionTransaction> get copyWith => _$AuctionTransactionCopyWithImpl<AuctionTransaction>(this as AuctionTransaction, _$identity);

  /// Serializes this AuctionTransaction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuctionTransaction&&(identical(other.id, id) || other.id == id)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.itemDescription, itemDescription) || other.itemDescription == itemDescription)&&(identical(other.price, price) || other.price == price)&&(identical(other.status, status) || other.status == status)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.auctionId, auctionId) || other.auctionId == auctionId)&&(identical(other.buyerId, buyerId) || other.buyerId == buyerId)&&(identical(other.buyerName, buyerName) || other.buyerName == buyerName)&&(identical(other.buyerEmail, buyerEmail) || other.buyerEmail == buyerEmail)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.sellerName, sellerName) || other.sellerName == sellerName)&&(identical(other.sellerEmail, sellerEmail) || other.sellerEmail == sellerEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemName,itemDescription,price,status,transactionDate,auctionId,buyerId,buyerName,buyerEmail,sellerId,sellerName,sellerEmail);

@override
String toString() {
  return 'AuctionTransaction(id: $id, itemName: $itemName, itemDescription: $itemDescription, price: $price, status: $status, transactionDate: $transactionDate, auctionId: $auctionId, buyerId: $buyerId, buyerName: $buyerName, buyerEmail: $buyerEmail, sellerId: $sellerId, sellerName: $sellerName, sellerEmail: $sellerEmail)';
}


}

/// @nodoc
abstract mixin class $AuctionTransactionCopyWith<$Res>  {
  factory $AuctionTransactionCopyWith(AuctionTransaction value, $Res Function(AuctionTransaction) _then) = _$AuctionTransactionCopyWithImpl;
@useResult
$Res call({
 int id, String itemName, String? itemDescription, double price, String status, DateTime? transactionDate, int auctionId, int? buyerId, String? buyerName, String? buyerEmail, int? sellerId, String? sellerName, String? sellerEmail
});




}
/// @nodoc
class _$AuctionTransactionCopyWithImpl<$Res>
    implements $AuctionTransactionCopyWith<$Res> {
  _$AuctionTransactionCopyWithImpl(this._self, this._then);

  final AuctionTransaction _self;
  final $Res Function(AuctionTransaction) _then;

/// Create a copy of AuctionTransaction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemName = null,Object? itemDescription = freezed,Object? price = null,Object? status = null,Object? transactionDate = freezed,Object? auctionId = null,Object? buyerId = freezed,Object? buyerName = freezed,Object? buyerEmail = freezed,Object? sellerId = freezed,Object? sellerName = freezed,Object? sellerEmail = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,itemDescription: freezed == itemDescription ? _self.itemDescription : itemDescription // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,transactionDate: freezed == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,auctionId: null == auctionId ? _self.auctionId : auctionId // ignore: cast_nullable_to_non_nullable
as int,buyerId: freezed == buyerId ? _self.buyerId : buyerId // ignore: cast_nullable_to_non_nullable
as int?,buyerName: freezed == buyerName ? _self.buyerName : buyerName // ignore: cast_nullable_to_non_nullable
as String?,buyerEmail: freezed == buyerEmail ? _self.buyerEmail : buyerEmail // ignore: cast_nullable_to_non_nullable
as String?,sellerId: freezed == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as int?,sellerName: freezed == sellerName ? _self.sellerName : sellerName // ignore: cast_nullable_to_non_nullable
as String?,sellerEmail: freezed == sellerEmail ? _self.sellerEmail : sellerEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuctionTransaction].
extension AuctionTransactionPatterns on AuctionTransaction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuctionTransaction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuctionTransaction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuctionTransaction value)  $default,){
final _that = this;
switch (_that) {
case _AuctionTransaction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuctionTransaction value)?  $default,){
final _that = this;
switch (_that) {
case _AuctionTransaction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String itemName,  String? itemDescription,  double price,  String status,  DateTime? transactionDate,  int auctionId,  int? buyerId,  String? buyerName,  String? buyerEmail,  int? sellerId,  String? sellerName,  String? sellerEmail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuctionTransaction() when $default != null:
return $default(_that.id,_that.itemName,_that.itemDescription,_that.price,_that.status,_that.transactionDate,_that.auctionId,_that.buyerId,_that.buyerName,_that.buyerEmail,_that.sellerId,_that.sellerName,_that.sellerEmail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String itemName,  String? itemDescription,  double price,  String status,  DateTime? transactionDate,  int auctionId,  int? buyerId,  String? buyerName,  String? buyerEmail,  int? sellerId,  String? sellerName,  String? sellerEmail)  $default,) {final _that = this;
switch (_that) {
case _AuctionTransaction():
return $default(_that.id,_that.itemName,_that.itemDescription,_that.price,_that.status,_that.transactionDate,_that.auctionId,_that.buyerId,_that.buyerName,_that.buyerEmail,_that.sellerId,_that.sellerName,_that.sellerEmail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String itemName,  String? itemDescription,  double price,  String status,  DateTime? transactionDate,  int auctionId,  int? buyerId,  String? buyerName,  String? buyerEmail,  int? sellerId,  String? sellerName,  String? sellerEmail)?  $default,) {final _that = this;
switch (_that) {
case _AuctionTransaction() when $default != null:
return $default(_that.id,_that.itemName,_that.itemDescription,_that.price,_that.status,_that.transactionDate,_that.auctionId,_that.buyerId,_that.buyerName,_that.buyerEmail,_that.sellerId,_that.sellerName,_that.sellerEmail);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuctionTransaction implements AuctionTransaction {
  const _AuctionTransaction({required this.id, required this.itemName, this.itemDescription, required this.price, required this.status, this.transactionDate, required this.auctionId, this.buyerId, this.buyerName, this.buyerEmail, this.sellerId, this.sellerName, this.sellerEmail});
  factory _AuctionTransaction.fromJson(Map<String, dynamic> json) => _$AuctionTransactionFromJson(json);

@override final  int id;
@override final  String itemName;
@override final  String? itemDescription;
@override final  double price;
@override final  String status;
@override final  DateTime? transactionDate;
@override final  int auctionId;
@override final  int? buyerId;
@override final  String? buyerName;
@override final  String? buyerEmail;
@override final  int? sellerId;
@override final  String? sellerName;
@override final  String? sellerEmail;

/// Create a copy of AuctionTransaction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuctionTransactionCopyWith<_AuctionTransaction> get copyWith => __$AuctionTransactionCopyWithImpl<_AuctionTransaction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuctionTransactionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuctionTransaction&&(identical(other.id, id) || other.id == id)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.itemDescription, itemDescription) || other.itemDescription == itemDescription)&&(identical(other.price, price) || other.price == price)&&(identical(other.status, status) || other.status == status)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.auctionId, auctionId) || other.auctionId == auctionId)&&(identical(other.buyerId, buyerId) || other.buyerId == buyerId)&&(identical(other.buyerName, buyerName) || other.buyerName == buyerName)&&(identical(other.buyerEmail, buyerEmail) || other.buyerEmail == buyerEmail)&&(identical(other.sellerId, sellerId) || other.sellerId == sellerId)&&(identical(other.sellerName, sellerName) || other.sellerName == sellerName)&&(identical(other.sellerEmail, sellerEmail) || other.sellerEmail == sellerEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemName,itemDescription,price,status,transactionDate,auctionId,buyerId,buyerName,buyerEmail,sellerId,sellerName,sellerEmail);

@override
String toString() {
  return 'AuctionTransaction(id: $id, itemName: $itemName, itemDescription: $itemDescription, price: $price, status: $status, transactionDate: $transactionDate, auctionId: $auctionId, buyerId: $buyerId, buyerName: $buyerName, buyerEmail: $buyerEmail, sellerId: $sellerId, sellerName: $sellerName, sellerEmail: $sellerEmail)';
}


}

/// @nodoc
abstract mixin class _$AuctionTransactionCopyWith<$Res> implements $AuctionTransactionCopyWith<$Res> {
  factory _$AuctionTransactionCopyWith(_AuctionTransaction value, $Res Function(_AuctionTransaction) _then) = __$AuctionTransactionCopyWithImpl;
@override @useResult
$Res call({
 int id, String itemName, String? itemDescription, double price, String status, DateTime? transactionDate, int auctionId, int? buyerId, String? buyerName, String? buyerEmail, int? sellerId, String? sellerName, String? sellerEmail
});




}
/// @nodoc
class __$AuctionTransactionCopyWithImpl<$Res>
    implements _$AuctionTransactionCopyWith<$Res> {
  __$AuctionTransactionCopyWithImpl(this._self, this._then);

  final _AuctionTransaction _self;
  final $Res Function(_AuctionTransaction) _then;

/// Create a copy of AuctionTransaction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemName = null,Object? itemDescription = freezed,Object? price = null,Object? status = null,Object? transactionDate = freezed,Object? auctionId = null,Object? buyerId = freezed,Object? buyerName = freezed,Object? buyerEmail = freezed,Object? sellerId = freezed,Object? sellerName = freezed,Object? sellerEmail = freezed,}) {
  return _then(_AuctionTransaction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,itemDescription: freezed == itemDescription ? _self.itemDescription : itemDescription // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,transactionDate: freezed == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,auctionId: null == auctionId ? _self.auctionId : auctionId // ignore: cast_nullable_to_non_nullable
as int,buyerId: freezed == buyerId ? _self.buyerId : buyerId // ignore: cast_nullable_to_non_nullable
as int?,buyerName: freezed == buyerName ? _self.buyerName : buyerName // ignore: cast_nullable_to_non_nullable
as String?,buyerEmail: freezed == buyerEmail ? _self.buyerEmail : buyerEmail // ignore: cast_nullable_to_non_nullable
as String?,sellerId: freezed == sellerId ? _self.sellerId : sellerId // ignore: cast_nullable_to_non_nullable
as int?,sellerName: freezed == sellerName ? _self.sellerName : sellerName // ignore: cast_nullable_to_non_nullable
as String?,sellerEmail: freezed == sellerEmail ? _self.sellerEmail : sellerEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
