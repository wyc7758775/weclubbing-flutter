import 'package:com_weclubbing_vicpalm/routes/order/models/customer_order_info_entity.dart';

customerOrderInfoEntityFromJson(
    CustomerOrderInfoEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['writeOffCode'] != null) {
    data.writeOffCode = json['writeOffCode'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['onshelfStoreCode'] != null) {
    data.onshelfStoreCode = json['onshelfStoreCode'].toString();
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  if (json['productTypeCode'] != null) {
    data.productTypeCode = json['productTypeCode'].toString();
  }
  if (json['productName'] != null) {
    data.productName = json['productName'].toString();
  }
  if (json['productDescription'] != null) {
    data.productDescription = json['productDescription'].toString();
  }
  if (json['productUrl'] != null) {
    data.productUrl = json['productUrl'].toString();
  }
  if (json['productFileUrls'] != null) {
    data.productFileUrls = (json['productFileUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['num'] != null) {
    data.num =
        json['num'] is String ? int.tryParse(json['num']) : json['num'].toInt();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['suggestedPrice'] != null) {
    data.suggestedPrice = json['suggestedPrice'] is String
        ? int.tryParse(json['suggestedPrice'])
        : json['suggestedPrice'].toInt();
  }
  if (json['totalPrice'] != null) {
    data.totalPrice = json['totalPrice'] is String
        ? int.tryParse(json['totalPrice'])
        : json['totalPrice'].toInt();
  }
  if (json['carriage'] != null) {
    data.carriage = json['carriage'] is String
        ? int.tryParse(json['carriage'])
        : json['carriage'].toInt();
  }
  if (json['damagePrice'] != null) {
    data.damagePrice = json['damagePrice'] is String
        ? int.tryParse(json['damagePrice'])
        : json['damagePrice'].toInt();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['lng'] != null) {
    data.lng =
        json['lng'] is String ? int.tryParse(json['lng']) : json['lng'].toInt();
  }
  if (json['lat'] != null) {
    data.lat =
        json['lat'] is String ? int.tryParse(json['lat']) : json['lat'].toInt();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['linkman'] != null) {
    data.linkman = json['linkman'].toString();
  }
  if (json['beginTime'] != null) {
    data.beginTime = json['beginTime'] is String
        ? int.tryParse(json['beginTime'])
        : json['beginTime'].toInt();
  }
  if (json['startTime'] != null) {
    data.startTime = json['startTime'] is String
        ? int.tryParse(json['startTime'])
        : json['startTime'].toInt();
  }
  if (json['finishedTime'] != null) {
    data.finishedTime = json['finishedTime'] is String
        ? int.tryParse(json['finishedTime'])
        : json['finishedTime'].toInt();
  }
  if (json['dueTime'] != null) {
    data.dueTime = json['dueTime'] is String
        ? int.tryParse(json['dueTime'])
        : json['dueTime'].toInt();
  }
  if (json['customerOrderMemo'] != null) {
    data.customerOrderMemo = json['customerOrderMemo'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['isCustomerReaded'] != null) {
    data.isCustomerReaded = json['isCustomerReaded'] is String
        ? int.tryParse(json['isCustomerReaded'])
        : json['isCustomerReaded'].toInt();
  }
  if (json['isStoreReaded'] != null) {
    data.isStoreReaded = json['isStoreReaded'] is String
        ? int.tryParse(json['isStoreReaded'])
        : json['isStoreReaded'].toInt();
  }
  if (json['isOnshelfReaded'] != null) {
    data.isOnshelfReaded = json['isOnshelfReaded'] is String
        ? int.tryParse(json['isOnshelfReaded'])
        : json['isOnshelfReaded'].toInt();
  }
  if (json['autoFinishTime'] != null) {
    data.autoFinishTime = json['autoFinishTime'] is String
        ? int.tryParse(json['autoFinishTime'])
        : json['autoFinishTime'].toInt();
  }
  if (json['returnAble'] != null) {
    data.returnAble = json['returnAble'] is String
        ? int.tryParse(json['returnAble'])
        : json['returnAble'].toInt();
  }
  if (json['autoDrawback'] != null) {
    data.autoDrawback = json['autoDrawback'] is String
        ? int.tryParse(json['autoDrawback'])
        : json['autoDrawback'].toInt();
  }
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'].toString();
  }
  if (json['skuName'] != null) {
    data.skuName = json['skuName'].toString();
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
  }
  if (json['openTime'] != null) {
    data.openTime = json['openTime'] is String
        ? int.tryParse(json['openTime'])
        : json['openTime'].toInt();
  }
  if (json['supplyPrice'] != null) {
    data.supplyPrice = json['supplyPrice'] is String
        ? int.tryParse(json['supplyPrice'])
        : json['supplyPrice'].toInt();
  }
  if (json['addressType'] != null) {
    data.addressType = json['addressType'].toString();
  }
  if (json['isSigned'] != null) {
    data.isSigned = json['isSigned'] is String
        ? int.tryParse(json['isSigned'])
        : json['isSigned'].toInt();
  }
  if (json['fileUrl'] != null) {
    data.fileUrl = json['fileUrl'].toString();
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
  if (json['startDeliveryTime'] != null) {
    data.startDeliveryTime = json['startDeliveryTime'] is String
        ? int.tryParse(json['startDeliveryTime'])
        : json['startDeliveryTime'].toInt();
  }
  if (json['endDeliveryTime'] != null) {
    data.endDeliveryTime = json['endDeliveryTime'] is String
        ? int.tryParse(json['endDeliveryTime'])
        : json['endDeliveryTime'].toInt();
  }
  if (json['startPayTime'] != null) {
    data.startPayTime = json['startPayTime'] is String
        ? int.tryParse(json['startPayTime'])
        : json['startPayTime'].toInt();
  }
  if (json['endPayTime'] != null) {
    data.endPayTime = json['endPayTime'] is String
        ? int.tryParse(json['endPayTime'])
        : json['endPayTime'].toInt();
  }
  if (json['customerClient'] != null) {
    data.customerClient = json['customerClient'].toString();
  }
  if (json['startRemindTime'] != null) {
    data.startRemindTime = json['startRemindTime'] is String
        ? int.tryParse(json['startRemindTime'])
        : json['startRemindTime'].toInt();
  }
  if (json['endRemindTime'] != null) {
    data.endRemindTime = json['endRemindTime'] is String
        ? int.tryParse(json['endRemindTime'])
        : json['endRemindTime'].toInt();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['returnAbleEnum'] != null) {
    data.returnAbleEnum = json['returnAbleEnum'].toString();
  }
  if (json['autoDrawbackEnum'] != null) {
    data.autoDrawbackEnum = json['autoDrawbackEnum'].toString();
  }
  if (json['eventCode'] != null) {
    data.eventCode = json['eventCode'].toString();
  }
  if (json['payMode'] != null) {
    data.payMode = json['payMode'].toString();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['activity'] != null) {
    data.activity = json['activity'];
  }
  if (json['trackingNumberExist'] != null) {
    data.trackingNumberExist = json['trackingNumberExist'];
  }
  if (json['eventTypeCode'] != null) {
    data.eventTypeCode = json['eventTypeCode'].toString();
  }
  if (json['customerTaskStatus'] != null) {
    data.customerTaskStatus = json['customerTaskStatus'].toString();
  }
  if (json['storeTaskStatus'] != null) {
    data.storeTaskStatus = json['storeTaskStatus'].toString();
  }
  if (json['trackingNumber'] != null) {
    data.trackingNumber = json['trackingNumber'].toString();
  }
  if (json['isSignedEnum'] != null) {
    data.isSignedEnum = json['isSignedEnum'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'] is String
        ? double.tryParse(json['priceYuan'])
        : json['priceYuan'].toDouble();
  }
  if (json['totalPriceYuan'] != null) {
    data.totalPriceYuan = json['totalPriceYuan'] is String
        ? double.tryParse(json['totalPriceYuan'])
        : json['totalPriceYuan'].toDouble();
  }
  if (json['isAutoFinished'] != null) {
    data.isAutoFinished = json['isAutoFinished'] is String
        ? int.tryParse(json['isAutoFinished'])
        : json['isAutoFinished'].toInt();
  }
  if (json['eventTypeCodeName'] != null) {
    data.eventTypeCodeName = json['eventTypeCodeName'].toString();
  }
  if (json['isCustomerReadedEnum'] != null) {
    data.isCustomerReadedEnum = json['isCustomerReadedEnum'].toString();
  }
  if (json['isStoreReadedEnum'] != null) {
    data.isStoreReadedEnum = json['isStoreReadedEnum'].toString();
  }
  if (json['isOnshelfReadedEnum'] != null) {
    data.isOnshelfReadedEnum = json['isOnshelfReadedEnum'].toString();
  }
  if (json['myStoreIncomeAmount'] != null) {
    data.myStoreIncomeAmount = json['myStoreIncomeAmount'] is String
        ? int.tryParse(json['myStoreIncomeAmount'])
        : json['myStoreIncomeAmount'].toInt();
  }
  if (json['myStoreIncomeAmountYuan'] != null) {
    data.myStoreIncomeAmountYuan = json['myStoreIncomeAmountYuan'].toString();
  }
  if (json['bonusAmount'] != null) {
    data.bonusAmount = json['bonusAmount'] is String
        ? int.tryParse(json['bonusAmount'])
        : json['bonusAmount'].toInt();
  }
  if (json['bonusAmountYuan'] != null) {
    data.bonusAmountYuan = json['bonusAmountYuan'].toString();
  }
  if (json['managerBonusAmount'] != null) {
    data.managerBonusAmount = json['managerBonusAmount'] is String
        ? int.tryParse(json['managerBonusAmount'])
        : json['managerBonusAmount'].toInt();
  }
  if (json['managerBonusAmountYuan'] != null) {
    data.managerBonusAmountYuan = json['managerBonusAmountYuan'].toString();
  }
  if (json['payStatus'] != null) {
    data.payStatus = json['payStatus'] is String
        ? int.tryParse(json['payStatus'])
        : json['payStatus'].toInt();
  }
  if (json['simpleStatusStr'] != null) {
    data.simpleStatusStr = json['simpleStatusStr'].toString();
  }
  return data;
}

Map<String, dynamic> customerOrderInfoEntityToJson(
    CustomerOrderInfoEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['writeOffCode'] = entity.writeOffCode;
  data['productCode'] = entity.productCode;
  data['storeCode'] = entity.storeCode;
  data['onshelfStoreCode'] = entity.onshelfStoreCode;
  data['userCode'] = entity.userCode;
  data['productTypeCode'] = entity.productTypeCode;
  data['productName'] = entity.productName;
  data['productDescription'] = entity.productDescription;
  data['productUrl'] = entity.productUrl;
  data['productFileUrls'] = entity.productFileUrls;
  data['num'] = entity.num;
  data['price'] = entity.price;
  data['suggestedPrice'] = entity.suggestedPrice;
  data['totalPrice'] = entity.totalPrice;
  data['carriage'] = entity.carriage;
  data['damagePrice'] = entity.damagePrice;
  data['address'] = entity.address;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['phone'] = entity.phone;
  data['linkman'] = entity.linkman;
  data['beginTime'] = entity.beginTime;
  data['startTime'] = entity.startTime;
  data['finishedTime'] = entity.finishedTime;
  data['dueTime'] = entity.dueTime;
  data['customerOrderMemo'] = entity.customerOrderMemo;
  data['typeCode'] = entity.typeCode;
  data['isCustomerReaded'] = entity.isCustomerReaded;
  data['isStoreReaded'] = entity.isStoreReaded;
  data['isOnshelfReaded'] = entity.isOnshelfReaded;
  data['autoFinishTime'] = entity.autoFinishTime;
  data['returnAble'] = entity.returnAble;
  data['autoDrawback'] = entity.autoDrawback;
  data['skuProperties'] = entity.skuProperties;
  data['skuName'] = entity.skuName;
  data['onshelfCode'] = entity.onshelfCode;
  data['openTime'] = entity.openTime;
  data['supplyPrice'] = entity.supplyPrice;
  data['addressType'] = entity.addressType;
  data['isSigned'] = entity.isSigned;
  data['fileUrl'] = entity.fileUrl;
  data['provinceName'] = entity.provinceName;
  data['provinceCode'] = entity.provinceCode;
  data['cityName'] = entity.cityName;
  data['cityCode'] = entity.cityCode;
  data['areaName'] = entity.areaName;
  data['areaCode'] = entity.areaCode;
  data['startDeliveryTime'] = entity.startDeliveryTime;
  data['endDeliveryTime'] = entity.endDeliveryTime;
  data['startPayTime'] = entity.startPayTime;
  data['endPayTime'] = entity.endPayTime;
  data['customerClient'] = entity.customerClient;
  data['startRemindTime'] = entity.startRemindTime;
  data['endRemindTime'] = entity.endRemindTime;
  data['statusName'] = entity.statusName;
  data['returnAbleEnum'] = entity.returnAbleEnum;
  data['autoDrawbackEnum'] = entity.autoDrawbackEnum;
  data['eventCode'] = entity.eventCode;
  data['payMode'] = entity.payMode;
  data['typeCodeName'] = entity.typeCodeName;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['activity'] = entity.activity;
  data['trackingNumberExist'] = entity.trackingNumberExist;
  data['eventTypeCode'] = entity.eventTypeCode;
  data['customerTaskStatus'] = entity.customerTaskStatus;
  data['storeTaskStatus'] = entity.storeTaskStatus;
  data['trackingNumber'] = entity.trackingNumber;
  data['isSignedEnum'] = entity.isSignedEnum;
  data['priceYuan'] = entity.priceYuan;
  data['totalPriceYuan'] = entity.totalPriceYuan;
  data['isAutoFinished'] = entity.isAutoFinished;
  data['eventTypeCodeName'] = entity.eventTypeCodeName;
  data['isCustomerReadedEnum'] = entity.isCustomerReadedEnum;
  data['isStoreReadedEnum'] = entity.isStoreReadedEnum;
  data['isOnshelfReadedEnum'] = entity.isOnshelfReadedEnum;
  data['myStoreIncomeAmount'] = entity.myStoreIncomeAmount;
  data['myStoreIncomeAmountYuan'] = entity.myStoreIncomeAmountYuan;
  data['bonusAmount'] = entity.bonusAmount;
  data['bonusAmountYuan'] = entity.bonusAmountYuan;
  data['managerBonusAmount'] = entity.managerBonusAmount;
  data['managerBonusAmountYuan'] = entity.managerBonusAmountYuan;
  data['payStatus'] = entity.payStatus;
  data['simpleStatusStr'] = entity.simpleStatusStr;
  return data;
}
