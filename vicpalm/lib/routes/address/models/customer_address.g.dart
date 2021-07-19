// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerAddress _$CustomerAddressFromJson(Map<String, dynamic> json) {
  return CustomerAddress(
    json['id'] as String?,
    json['status'] as int?,
    json['userCode'] as String?,
    json['address'] as String?,
    json['provinceName'] as String?,
    json['provinceCode'] as String?,
    json['cityName'] as String?,
    json['cityCode'] as String?,
    json['areaName'] as String?,
    json['areaCode'] as String?,
    json['phone'] as String?,
    json['linkman'] as String?,
    json['isDefault'] as int?,
    json['isDefaultEnum'] as String?,
  );
}

Map<String, dynamic> _$CustomerAddressToJson(CustomerAddress instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'userCode': instance.userCode,
      'address': instance.address,
      'provinceName': instance.provinceName,
      'provinceCode': instance.provinceCode,
      'cityName': instance.cityName,
      'cityCode': instance.cityCode,
      'areaName': instance.areaName,
      'areaCode': instance.areaCode,
      'phone': instance.phone,
      'linkman': instance.linkman,
      'isDefault': instance.isDefault,
      'isDefaultEnum': instance.isDefaultEnum,
    };
