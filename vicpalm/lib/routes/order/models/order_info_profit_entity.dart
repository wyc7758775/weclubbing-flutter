import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class OrderInfoProfitEntity with JsonConvert<OrderInfoProfitEntity> {
  int? id;
  int? status;
  String? code;
  String? storeCode;
  String? onshelfStoreCode;
  String? userCode;
  String? writeOffCode;
  String? productTypeCode;
  String? productName;
  String? productDescription;
  String? productFileUrl;
  dynamic productFileUrls;
  dynamic sourceType;
  String? eventCode;
  String? eventTypeCode;
  String? eventTitle;
  dynamic eventDescription;
  String? eventFileUrl;
  dynamic eventFileUrls;
  int? num;
  int? price;
  int? totalPrice;
  int? carriage;
  int? damagePrice;
  int? totalSupplyPrice;
  String? address;
  String? linkman;
  String? phone;
  String? addressType;
  String? customerOrderMemo;
  double? lng;
  double? lat;
  int? returnAble;
  int? isCustomerReaded;
  int? isStoreReaded;
  int? isOnshelfReaded;
  String? skuName;
  String? typeCode;
  bool? trackingNumberExist;
  int? isSigned;
  OrderInfoProfitStore? store;
  OrderInfoProfitOnshelfStore? onshelfStore;
  OrderInfoProfitUser? user;
  dynamic afterSale;
  int? startDeliveryTime;
  int? endDeliveryTime;
  int? startPayTime;
  int? endPayTime;
  int? dueTime;
  int? beginTime;
  int? afterSaleStatus;
  int? payStatus;
  String? customerTaskStatus;
  String? storeTaskStatus;
  dynamic customerBeforeAfterSale;
  dynamic storeBeforeAfterSale;
  dynamic finishedTime;
  dynamic infoJson;
  int? createdTime;
  dynamic remarks;
  dynamic productCode;
  dynamic skuProperties;
  dynamic onshelfCode;
  dynamic orderAfter;
  dynamic coupons;
  int? channelProductPrice;
  int? agentEventPrice;
  int? agentEventRetailProfit;
  int? shelfEventRetailProfit;
  String? typeCodeName;
  int? supplyPrice;
  String? totalPriceYuan;
  String? carriageYuan;
  String? priceYuan;
  String? damagePriceYuan;
}

class OrderInfoProfitStore with JsonConvert<OrderInfoProfitStore> {
  String? code;
  String? bgUrls;
  String? name;
  int? id;
  int? userId;
}

class OrderInfoProfitOnshelfStore
    with JsonConvert<OrderInfoProfitOnshelfStore> {
  String? code;
  String? bgUrls;
  String? name;
  int? id;
  int? userId;
}

class OrderInfoProfitUser with JsonConvert<OrderInfoProfitUser> {
  String? headimg;
  String? phone;
  String? nickname;
  int? id;
}
