// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) =>
    _RegisterRequest(
      email: json['email'] as String,
      fullName: json['fullName'] as String,
      password: json['password'] as String,
      phoneNumber: json['phoneNumber'] as String,
      role: json['role'] as String? ?? 'BUYER',
    );

Map<String, dynamic> _$RegisterRequestToJson(_RegisterRequest instance) =>
    <String, dynamic>{
      'email': instance.email,
      'fullName': instance.fullName,
      'password': instance.password,
      'phoneNumber': instance.phoneNumber,
      'role': instance.role,
    };
