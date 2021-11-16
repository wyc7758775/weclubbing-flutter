import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_coupons_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';

shoppingCartEntityFromJson(ShoppingCartEntity data, Map<String, dynamic> json) {
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['storeName'] != null) {
    data.storeName = json['storeName'].toString();
  }
  if (json['storePic'] != null) {
    data.storePic = json['storePic'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['items'] != null) {
    data.items = (json['items'] as List)
        .map((v) => ShoppingCartItems().fromJson(v))
        .toList();
  }
  if (json['isChoose'] != null) {
    data.isChoose = json['isChoose'];
  }
  if (json['logisticsItems'] != null) {
    data.logisticsItems = (json['logisticsItems'] as List)
        .map((v) => ShoppingCartItems().fromJson(v))
        .toList();
  }
  if (json['serviceItems'] != null) {
    data.serviceItems = (json['serviceItems'] as List)
        .map((v) => ShoppingCartItems().fromJson(v))
        .toList();
  }
  if (json['virtualItems'] != null) {
    data.virtualItems = (json['virtualItems'] as List)
        .map((v) => ShoppingCartItems().fromJson(v))
        .toList();
  }
  if (json['depositItems'] != null) {
    data.depositItems = (json['depositItems'] as List)
        .map((v) => ShoppingCartItems().fromJson(v))
        .toList();
  }
  if (json['freshItems'] != null) {
    data.freshItems = (json['freshItems'] as List)
        .map((v) => ShoppingCartItems().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> shoppingCartEntityToJson(ShoppingCartEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['storeCode'] = entity.storeCode;
  data['storeName'] = entity.storeName;
  data['storePic'] = entity.storePic;
  data['count'] = entity.count;
  data['items'] = entity.items.map((v) => v.toJson()).toList();
  data['isChoose'] = entity.isChoose;
  data['logisticsItems'] =
      entity.logisticsItems.map((v) => v.toJson()).toList();
  data['serviceItems'] = entity.serviceItems.map((v) => v.toJson()).toList();
  data['virtualItems'] = entity.virtualItems.map((v) => v.toJson()).toList();
  data['depositItems'] = entity.depositItems.map((v) => v.toJson()).toList();
  data['freshItems'] = entity.freshItems.map((v) => v.toJson()).toList();
  return data;
}

shoppingCartItemsFromJson(ShoppingCartItems data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
  }
  if (json['eventName'] != null) {
    data.eventName = json['eventName'].toString();
  }
  if (json['eventCode'] != null) {
    data.eventCode = json['eventCode'].toString();
  }
  if (json['eventFileJson'] != null) {
    data.eventFileJson = json['eventFileJson'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['productTypeCode'] != null) {
    data.productTypeCode = json['productTypeCode'].toString();
  }
  if (json['eventAddress'] != null) {
    data.eventAddress = json['eventAddress'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'].toString();
  }
  if (json['num'] != null) {
    data.num = json['num'].toString();
  }
  if (json['skuName'] != null) {
    data.skuName = json['skuName'].toString();
  }
  if (json['refUserCode'] != null) {
    data.refUserCode = json['refUserCode'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['weight'] != null) {
    data.weight = json['weight'] is String
        ? int.tryParse(json['weight'])
        : json['weight'].toInt();
  }
  if (json['addressType'] != null) {
    data.addressType = json['addressType'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['numPerUser'] != null) {
    data.numPerUser = json['numPerUser'] is String
        ? int.tryParse(json['numPerUser'])
        : json['numPerUser'].toInt();
  }
  if (json['autoFinishTime'] != null) {
    data.autoFinishTime = json['autoFinishTime'] is String
        ? int.tryParse(json['autoFinishTime'])
        : json['autoFinishTime'].toInt();
  }
  if (json['eventEndTime'] != null) {
    data.eventEndTime = json['eventEndTime'] is String
        ? int.tryParse(json['eventEndTime'])
        : json['eventEndTime'].toInt();
  }
  if (json['coupons'] != null) {
    data.coupons = (json['coupons'] as List)
        .map((v) => GoodsCouponsEntity().fromJson(v))
        .toList();
  }
  if (json['productTypeCodeName'] != null) {
    data.productTypeCodeName = json['productTypeCodeName'].toString();
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  if (json['eventAddr'] != null) {
    data.eventAddr = json['eventAddr'].toString();
  }
  if (json['eventLng'] != null) {
    data.eventLng = json['eventLng'].toString();
  }
  if (json['eventLat'] != null) {
    data.eventLat = json['eventLat'].toString();
  }
  if (json['isChoose'] != null) {
    data.isChoose = json['isChoose'];
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  return data;
}

Map<String, dynamic> shoppingCartItemsToJson(ShoppingCartItems entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['onshelfCode'] = entity.onshelfCode;
  data['eventName'] = entity.eventName;
  data['eventCode'] = entity.eventCode;
  data['eventFileJson'] = entity.eventFileJson;
  data['typeCode'] = entity.typeCode;
  data['productTypeCode'] = entity.productTypeCode;
  data['eventAddress'] = entity.eventAddress;
  data['price'] = entity.price;
  data['skuProperties'] = entity.skuProperties;
  data['num'] = entity.num;
  data['skuName'] = entity.skuName;
  data['refUserCode'] = entity.refUserCode;
  data['status'] = entity.status;
  data['stock'] = entity.stock;
  data['weight'] = entity.weight;
  data['addressType'] = entity.addressType;
  data['productCode'] = entity.productCode;
  data['numPerUser'] = entity.numPerUser;
  data['autoFinishTime'] = entity.autoFinishTime;
  data['eventEndTime'] = entity.eventEndTime;
  data['coupons'] = entity.coupons?.map((v) => v.toJson())?.toList();
  data['productTypeCodeName'] = entity.productTypeCodeName;
  data['typeName'] = entity.typeName;
  data['eventAddr'] = entity.eventAddr;
  data['eventLng'] = entity.eventLng;
  data['eventLat'] = entity.eventLat;
  data['isChoose'] = entity.isChoose;
  data['storeCode'] = entity.storeCode;
  return data;
}

shoppingEventItemsFromJson(ShoppingEventItems data, Map<String, dynamic> json) {
  if (json['lng'] != null) {
    data.lng = json['lng'].toString();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'].toString();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['provinceName'] != null) {
    data.provinceName = json['provinceName'].toString();
  }
  if (json['provinceCode'] != null) {
    data.provinceCode = json['provinceCode'].toString();
  }
  if (json['cityName'] != null) {
    data.cityName = json['cityName'].toString();
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'].toString();
  }
  if (json['areaName'] != null) {
    data.areaName = json['areaName'].toString();
  }
  if (json['areaCode'] != null) {
    data.areaCode = json['areaCode'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['linkman'] != null) {
    data.linkman = json['linkman'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  return data;
}

Map<String, dynamic> shoppingEventItemsToJson(ShoppingEventItems entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['address'] = entity.address;
  data['provinceName'] = entity.provinceName;
  data['provinceCode'] = entity.provinceCode;
  data['cityName'] = entity.cityName;
  data['cityCode'] = entity.cityCode;
  data['areaName'] = entity.areaName;
  data['areaCode'] = entity.areaCode;
  data['phone'] = entity.phone;
  data['linkman'] = entity.linkman;
  data['storeCode'] = entity.storeCode;
  return data;
}
