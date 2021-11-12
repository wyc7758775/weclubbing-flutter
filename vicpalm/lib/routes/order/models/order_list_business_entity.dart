// import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
// import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';
//
// class OrderListBusinessEntity with JsonConvert<OrderListBusinessEntity> {
//   dynamic? orderKey;
//   dynamic? orderSort;
//   String? condition;
//   dynamic? filterKey;
//   dynamic? filter;
//   dynamic? extend;
//   int? count;
//   @JSONField(name: "list")
//   List<OrderListBusinessList>? xList;
//   int? index;
//   int? limit;
//   int? page;
//   bool? jumpEnable;
//   bool? firstDisable;
//   bool? prevDisable;
//   bool? nextDisable;
//   bool? lastDisable;
//   bool? jumpDisable;
//   dynamic? searchValue;
// }
//
// class OrderListBusinessList with JsonConvert<OrderListBusinessList> {
//   String? id;
//   String? code;
//   String? storeCode;
//   String? onshelfStoreCode;
//   String? userCode;
//   int? status;
//   int? totalPrice;
//   int? carriage;
//   int? count;
//   OrderListBusinessListStore? store;
//   OrderListBusinessListOnshelfStore? onshelfStore;
//   OrderListBusinessListUser? user;
//   String? address;
//   String? linkman;
//   String? phone;
//   String? addressType;
//   String? customerOrderMemo;
//   int? lng;
//   int? lat;
//   int? dueTime;
//   int? beginTime;
//   String? carriageBatchCode;
//   bool? trackingNumberExist;
//   int? endPayTime;
//   int? createdTime;
//   dynamic? modifiedTime;
//   dynamic? payMode;
//   int? startDeliveryTime;
//   int? endDeliveryTime;
//   List<OrderListBusinessListVariables>? variables;
//   List<OrderListBusinessListItems>? items;
//   int? isSigned;
//   int? payStatus;
//   dynamic? startTime;
//   dynamic? eventAddress;
//   int? eventLng;
//   int? eventLat;
//   int? payPrice;
//   dynamic? refUserCode;
//   dynamic? productCode;
//   dynamic? product;
//   OrderListBusinessListActivityInfo? activityInfo;
//   String? isSignedEnum;
// }
//
// class OrderListBusinessListStore with JsonConvert<OrderListBusinessListStore> {
//   String? code;
//   List<String>? bgUrls;
//   String? storePhone;
//   String? name;
//   int? id;
//   int? userId;
// }
//
// class OrderListBusinessListOnshelfStore
//     with JsonConvert<OrderListBusinessListOnshelfStore> {
//   String? code;
//   String? headimg;
//   String? phone;
//   List<String>? bgUrls;
//   String? name;
//   int? id;
//   int? userId;
// }
//
// class OrderListBusinessListUser with JsonConvert<OrderListBusinessListUser> {
//   String? headimg;
//   String? phone;
//   String? nickname;
//   int? id;
// }
//
// class OrderListBusinessListVariables
//     with JsonConvert<OrderListBusinessListVariables> {
//   String? id;
//   String? orderCode;
//   String? keyName;
//   String? value;
//   String? keyNameEnum;
//   String? keyNameName;
// }
//
// class OrderListBusinessListItems with JsonConvert<OrderListBusinessListItems> {
//   String? code;
//   String? productCode;
//   String? productTypeCode;
//   String? productName;
//   String? productDescription;
//   dynamic? productFileUrl;
//   List<String>? productFileUrls;
//   String? sourceType;
//   dynamic? infoJson;
//   String? supplyPrice;
//   String? eventCode;
//   String? eventTypeCode;
//   String? eventTitle;
//   dynamic? eventDescription;
//   dynamic? eventFileUrl;
//   List<String>? eventFileUrls;
//   int? num;
//   int? totalPrice;
//   int? discountsAmount;
//   String? skuName;
//   String? typeCode;
//   int? returnAble;
//   int? damagePrice;
//   int? price;
//   dynamic? afterSale;
//   List<OrderListBusinessListItemsCoupons>? coupons;
//   dynamic? eventAddress;
//   dynamic? eventLat;
//   dynamic? eventLng;
//   int? status;
//   dynamic? finishMemo;
//   int? balanceAmount;
//   int? autoFinishTime;
//   dynamic? remarks;
//   OrderListBusinessListItemsOrderAfter? orderAfter;
//   OrderListBusinessListItemsLogisticsInfo? logisticsInfo;
//   String? skuProperties;
//   String? userProvinceCode;
//   int? payPrice;
// }
//
// class OrderListBusinessListItemsCoupons
//     with JsonConvert<OrderListBusinessListItemsCoupons> {
//   String? id;
//   int? createdTime;
//   int? modifiedTime;
//   int? status;
//   String? code;
//   String? userCode;
//   dynamic? userNickname;
//   String? eventCode;
//   String? productCode;
//   String? storeCode;
//   String? customerOrderCode;
//   int? isVisible;
//   String? name;
//   String? typeCode;
//   int? startTime;
//   int? endTime;
//   int? value;
//   String? operation;
//   int? minPrice;
//   int? typeCount;
//   String? skuProperties;
//   String? onshelfCode;
//   String? batchCode;
//   dynamic? cartCode;
//   dynamic? type;
//   String? typeCodeName;
//   String? typeCodeEnum;
//   String? operationEnum;
//   double? valueYuan;
//   String? statusStr;
// }
//
// class OrderListBusinessListItemsOrderAfter
//     with JsonConvert<OrderListBusinessListItemsOrderAfter> {
//   String? id;
//   String? orderCode;
//   int? isOfflinePay;
//   int? retailPrice;
//   int? sharePartnerBonus;
//   int? causePartnerBonus;
//   int? channelProductPrice;
//   int? shareholderBonusPrice;
//   int? consignorBonusPrice;
// }
//
// class OrderListBusinessListItemsLogisticsInfo
//     with JsonConvert<OrderListBusinessListItemsLogisticsInfo> {
//   String? isArrival;
//   int? carriagePrice;
//   String? tag;
//   String? type;
//   String? tips;
// }
//
// class OrderListBusinessListActivityInfo
//     with JsonConvert<OrderListBusinessListActivityInfo> {
//   String? activityCode;
//   String? activityType;
//   String? teamCode;
//   int? time;
//   String? groupNum;
//   int? endTime;
//   dynamic? members;
//   dynamic? teamNum;
// }
