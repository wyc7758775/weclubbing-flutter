// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_cart_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShoppingCartResponse _$ShoppingCartResponseFromJson(Map<String, dynamic> json) {
  return ShoppingCartResponse(
    json['result'] as bool?,
    json['resultCode'] as String?,
    json['message'] as String?,
    json['data'] as List<dynamic>?,
  );
}

Map<String, dynamic> _$ShoppingCartResponseToJson(
        ShoppingCartResponse instance) =>
    <String, dynamic>{
      'result': instance.result,
      'resultCode': instance.resultCode,
      'message': instance.message,
      'data': instance.data,
    };
