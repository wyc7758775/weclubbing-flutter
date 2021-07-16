// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_address_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerAddressResponse _$CustomerAddressResponseFromJson(
    Map<String, dynamic> json) {
  return CustomerAddressResponse(
    json['result'] as bool?,
    json['resultCode'] as String?,
    json['message'] as String?,
    json['data'] == null
        ? null
        : CustomerAddress.fromJson(json['data'] as Map<String, dynamic>),
  );
}

Map<String, dynamic> _$CustomerAddressResponseToJson(
        CustomerAddressResponse instance) =>
    <String, dynamic>{
      'result': instance.result,
      'resultCode': instance.resultCode,
      'message': instance.message,
      'data': instance.data,
    };
