import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class OrderInfoProfitEntity with JsonConvert<OrderInfoProfitEntity> {
  late int id;
  late int status;
  late String code;
  late String storeCode;
  late String onshelfStoreCode;
  late String userCode;
  late String writeOffCode;
  late String productTypeCode;
  late String productName;
  late String productDescription;
  late String productFileUrl;
  late dynamic productFileUrls;
  late dynamic sourceType;
  late String eventCode;
  late String eventTypeCode;
  late String eventTitle;
  late dynamic eventDescription;
  late String eventFileUrl;
  late dynamic eventFileUrls;
  late int num;
  late int price;
  late int totalPrice;
  late int carriage;
  late int damagePrice;
  late int totalSupplyPrice;
  late String address;
  late String linkman;
  late String phone;
  late String addressType;
  late String customerOrderMemo;
  late double lng;
  late double lat;
  late int returnAble;
  late int isCustomerReaded;
  late int isStoreReaded;
  late int isOnshelfReaded;
  late String skuName;
  late String typeCode;
  late bool trackingNumberExist;
  late int isSigned;
  late OrderInfoProfitStore store;
  late OrderInfoProfitOnshelfStore onshelfStore;
  late OrderInfoProfitUser user;
  late dynamic afterSale;
  late int startDeliveryTime;
  late int endDeliveryTime;
  late int startPayTime;
  late int endPayTime;
  late int dueTime;
  late int beginTime;
  late int afterSaleStatus;
  late int payStatus;
  late String customerTaskStatus;
  late String storeTaskStatus;
  late dynamic customerBeforeAfterSale;
  late dynamic storeBeforeAfterSale;
  late dynamic finishedTime;
  late dynamic infoJson;
  late int createdTime;
  late dynamic remarks;
  late dynamic productCode;
  late dynamic skuProperties;
  late dynamic onshelfCode;
  late dynamic orderAfter;
  late dynamic coupons;
  late int channelProductPrice;
  late int agentEventPrice;
  late int agentEventRetailProfit;
  late int shelfEventRetailProfit;
  late String typeCodeName;
  late int supplyPrice;
  late String totalPriceYuan;
  late String carriageYuan;
  late String priceYuan;
  late String damagePriceYuan;
}

class OrderInfoProfitStore with JsonConvert<OrderInfoProfitStore> {
  late String code;
  late String bgUrls;
  late String name;
  late int id;
  late int userId;
}

class OrderInfoProfitOnshelfStore
    with JsonConvert<OrderInfoProfitOnshelfStore> {
  late String code;
  late String bgUrls;
  late String name;
  late int id;
  late int userId;
}

class OrderInfoProfitUser with JsonConvert<OrderInfoProfitUser> {
  late String headimg;
  late String phone;
  late String nickname;
  late int id;
}
