// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddressListResponse _$AddressListResponseFromJson(Map<String, dynamic> json) {
  return AddressListResponse(
    json['result'] as bool?,
    json['resultCode'] as String?,
    json['message'] as String?,
    (json['data'] as List<dynamic>)
        .map((e) => CustomerAddress.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

Map<String, dynamic> _$AddressListResponseToJson(
        AddressListResponse instance) =>
    <String, dynamic>{
      'result': instance.result,
      'resultCode': instance.resultCode,
      'message': instance.message,
      'data': instance.data,
    };
