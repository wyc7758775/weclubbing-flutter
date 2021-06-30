// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignInRequestModel _$SignInRequestModelFromJson(Map<String, dynamic> json) {
  return SignInRequestModel(
    username: json['username'] as String,
    password: json['password'] as String,
    loginType: json['loginType'] as String,
    key: json['key'] as String,
  );
}

Map<String, dynamic> _$SignInRequestModelToJson(SignInRequestModel instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      'loginType': instance.loginType,
      'key': instance.key,
    };
