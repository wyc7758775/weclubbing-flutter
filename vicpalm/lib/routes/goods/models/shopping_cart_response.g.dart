// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_cart_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShoppingCartResponse _$ShoppingCartResponseFromJson(Map<String, dynamic> json) {
  return ShoppingCartResponse(
    json['result'] as bool,
    json['resultCode'] as String,
    json['message'] as String,
    (json['data'] as List<dynamic>?)
        ?.map((e) => Data.fromJson(e as Map<String, dynamic>))
        .toList(),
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

Data _$DataFromJson(Map<String, dynamic> json) {
  return Data(
    json['storeCode'] as String?,
    json['storeName'] as String?,
    json['storePic'] as String?,
    json['count'] as int?,
    (json['items'] as List<dynamic>?)
        ?.map((e) => Items.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'storeCode': instance.storeCode,
      'storeName': instance.storeName,
      'storePic': instance.storePic,
      'count': instance.count,
      'items': instance.items,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) {
  return Items(
    json['id'] as String?,
    json['code'] as String?,
    json['onshelfCode'] as String?,
    json['eventCode'] as String?,
    json['eventName'] as String?,
    json['eventFileJson'] as String?,
    json['typeCode'] as String?,
    json['productTypeCode'] as String?,
    json['price'] as int?,
    json['skuProperties'] as String?,
    json['num'] as String?,
    json['skuName'] as String?,
    json['status'] as int?,
    json['stock'] as int?,
    json['addressType'] as String?,
    json['productCode'] as String?,
    json['coupons'] as List<dynamic>?,
    json['productTypeCodeName'] as String?,
    json['typeName'] as String?,
  );
}

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'onshelfCode': instance.onshelfCode,
      'eventCode': instance.eventCode,
      'eventName': instance.eventName,
      'eventFileJson': instance.eventFileJson,
      'typeCode': instance.typeCode,
      'productTypeCode': instance.productTypeCode,
      'price': instance.price,
      'skuProperties': instance.skuProperties,
      'num': instance.num,
      'skuName': instance.skuName,
      'status': instance.status,
      'stock': instance.stock,
      'addressType': instance.addressType,
      'productCode': instance.productCode,
      'coupons': instance.coupons,
      'productTypeCodeName': instance.productTypeCodeName,
      'typeName': instance.typeName,
    };
