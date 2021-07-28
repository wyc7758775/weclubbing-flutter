import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///购物车实体
class ShoppingCartEntity with JsonConvert<ShoppingCartEntity> {
  late String? storeCode;
  late String? storeName;
  late String? storePic;
  late int? count;
  late List<ShoppingCartItems>? items;
}

///商品Item
class ShoppingCartItems with JsonConvert<ShoppingCartItems> {
  late String? id;
  late String? code;
  late String? onshelfCode;
  late String? eventName;
  late String? eventCode;
  late String? eventFileJson;
  late String? typeCode;
  late String? productTypeCode;
  late String? eventAddress;
  late int? price;
  late String? skuProperties;
  late String? num;
  late String? skuName;
  late int? status;
  late int? stock;
  late String? addressType;
  late String? productCode;
  late int? numPerUser;
  late int? autoFinishTime;
  // late List<dynamic>? coupons;
  late String? productTypeCodeName;
  late String? typeName;
}
