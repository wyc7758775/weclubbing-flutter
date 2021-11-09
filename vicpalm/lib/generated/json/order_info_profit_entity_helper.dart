import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_profit_entity.dart';

orderInfoProfitEntityFromJson(
    OrderInfoProfitEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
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
  if (json['writeOffCode'] != null) {
    data.writeOffCode = json['writeOffCode'].toString();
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
  if (json['productFileUrl'] != null) {
    data.productFileUrl = json['productFileUrl'].toString();
  }
  if (json['productFileUrls'] != null) {
    data.productFileUrls = json['productFileUrls'];
  }
  if (json['sourceType'] != null) {
    data.sourceType = json['sourceType'];
  }
  if (json['eventCode'] != null) {
    data.eventCode = json['eventCode'].toString();
  }
  if (json['eventTypeCode'] != null) {
    data.eventTypeCode = json['eventTypeCode'].toString();
  }
  if (json['eventTitle'] != null) {
    data.eventTitle = json['eventTitle'].toString();
  }
  if (json['eventDescription'] != null) {
    data.eventDescription = json['eventDescription'];
  }
  if (json['eventFileUrl'] != null) {
    data.eventFileUrl = json['eventFileUrl'].toString();
  }
  if (json['eventFileUrls'] != null) {
    data.eventFileUrls = json['eventFileUrls'];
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
  if (json['totalSupplyPrice'] != null) {
    data.totalSupplyPrice = json['totalSupplyPrice'] is String
        ? int.tryParse(json['totalSupplyPrice'])
        : json['totalSupplyPrice'].toInt();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['linkman'] != null) {
    data.linkman = json['linkman'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['addressType'] != null) {
    data.addressType = json['addressType'].toString();
  }
  if (json['customerOrderMemo'] != null) {
    data.customerOrderMemo = json['customerOrderMemo'].toString();
  }
  if (json['lng'] != null) {
    data.lng = json['lng'] is String
        ? double.tryParse(json['lng'])
        : json['lng'].toDouble();
  }
  if (json['lat'] != null) {
    data.lat = json['lat'] is String
        ? double.tryParse(json['lat'])
        : json['lat'].toDouble();
  }
  if (json['returnAble'] != null) {
    data.returnAble = json['returnAble'] is String
        ? int.tryParse(json['returnAble'])
        : json['returnAble'].toInt();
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
  if (json['skuName'] != null) {
    data.skuName = json['skuName'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['trackingNumberExist'] != null) {
    data.trackingNumberExist = json['trackingNumberExist'];
  }
  if (json['isSigned'] != null) {
    data.isSigned = json['isSigned'] is String
        ? int.tryParse(json['isSigned'])
        : json['isSigned'].toInt();
  }
  if (json['store'] != null) {
    data.store = OrderInfoProfitStore().fromJson(json['store']);
  }
  if (json['onshelfStore'] != null) {
    data.onshelfStore =
        OrderInfoProfitOnshelfStore().fromJson(json['onshelfStore']);
  }
  if (json['user'] != null) {
    data.user = OrderInfoProfitUser().fromJson(json['user']);
  }
  if (json['afterSale'] != null) {
    data.afterSale = json['afterSale'];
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
  if (json['dueTime'] != null) {
    data.dueTime = json['dueTime'] is String
        ? int.tryParse(json['dueTime'])
        : json['dueTime'].toInt();
  }
  if (json['beginTime'] != null) {
    data.beginTime = json['beginTime'] is String
        ? int.tryParse(json['beginTime'])
        : json['beginTime'].toInt();
  }
  if (json['afterSaleStatus'] != null) {
    data.afterSaleStatus = json['afterSaleStatus'] is String
        ? int.tryParse(json['afterSaleStatus'])
        : json['afterSaleStatus'].toInt();
  }
  if (json['payStatus'] != null) {
    data.payStatus = json['payStatus'] is String
        ? int.tryParse(json['payStatus'])
        : json['payStatus'].toInt();
  }
  if (json['customerTaskStatus'] != null) {
    data.customerTaskStatus = json['customerTaskStatus'].toString();
  }
  if (json['storeTaskStatus'] != null) {
    data.storeTaskStatus = json['storeTaskStatus'].toString();
  }
  if (json['customerBeforeAfterSale'] != null) {
    data.customerBeforeAfterSale = json['customerBeforeAfterSale'];
  }
  if (json['storeBeforeAfterSale'] != null) {
    data.storeBeforeAfterSale = json['storeBeforeAfterSale'];
  }
  if (json['finishedTime'] != null) {
    data.finishedTime = json['finishedTime'];
  }
  if (json['infoJson'] != null) {
    data.infoJson = json['infoJson'];
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['remarks'] != null) {
    data.remarks = json['remarks'];
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'];
  }
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'];
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'];
  }
  if (json['orderAfter'] != null) {
    data.orderAfter = json['orderAfter'];
  }
  if (json['coupons'] != null) {
    data.coupons = json['coupons'];
  }
  if (json['channelProductPrice'] != null) {
    data.channelProductPrice = json['channelProductPrice'] is String
        ? int.tryParse(json['channelProductPrice'])
        : json['channelProductPrice'].toInt();
  }
  if (json['agentEventPrice'] != null) {
    data.agentEventPrice = json['agentEventPrice'] is String
        ? int.tryParse(json['agentEventPrice'])
        : json['agentEventPrice'].toInt();
  }
  if (json['agentEventRetailProfit'] != null) {
    data.agentEventRetailProfit = json['agentEventRetailProfit'] is String
        ? int.tryParse(json['agentEventRetailProfit'])
        : json['agentEventRetailProfit'].toInt();
  }
  if (json['shelfEventRetailProfit'] != null) {
    data.shelfEventRetailProfit = json['shelfEventRetailProfit'] is String
        ? int.tryParse(json['shelfEventRetailProfit'])
        : json['shelfEventRetailProfit'].toInt();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['supplyPrice'] != null) {
    data.supplyPrice = json['supplyPrice'] is String
        ? int.tryParse(json['supplyPrice'])
        : json['supplyPrice'].toInt();
  }
  if (json['totalPriceYuan'] != null) {
    data.totalPriceYuan = json['totalPriceYuan'].toString();
  }
  if (json['carriageYuan'] != null) {
    data.carriageYuan = json['carriageYuan'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'].toString();
  }
  if (json['damagePriceYuan'] != null) {
    data.damagePriceYuan = json['damagePriceYuan'].toString();
  }
  return data;
}

Map<String, dynamic> orderInfoProfitEntityToJson(OrderInfoProfitEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['storeCode'] = entity.storeCode;
  data['onshelfStoreCode'] = entity.onshelfStoreCode;
  data['userCode'] = entity.userCode;
  data['writeOffCode'] = entity.writeOffCode;
  data['productTypeCode'] = entity.productTypeCode;
  data['productName'] = entity.productName;
  data['productDescription'] = entity.productDescription;
  data['productFileUrl'] = entity.productFileUrl;
  data['productFileUrls'] = entity.productFileUrls;
  data['sourceType'] = entity.sourceType;
  data['eventCode'] = entity.eventCode;
  data['eventTypeCode'] = entity.eventTypeCode;
  data['eventTitle'] = entity.eventTitle;
  data['eventDescription'] = entity.eventDescription;
  data['eventFileUrl'] = entity.eventFileUrl;
  data['eventFileUrls'] = entity.eventFileUrls;
  data['num'] = entity.num;
  data['price'] = entity.price;
  data['totalPrice'] = entity.totalPrice;
  data['carriage'] = entity.carriage;
  data['damagePrice'] = entity.damagePrice;
  data['totalSupplyPrice'] = entity.totalSupplyPrice;
  data['address'] = entity.address;
  data['linkman'] = entity.linkman;
  data['phone'] = entity.phone;
  data['addressType'] = entity.addressType;
  data['customerOrderMemo'] = entity.customerOrderMemo;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['returnAble'] = entity.returnAble;
  data['isCustomerReaded'] = entity.isCustomerReaded;
  data['isStoreReaded'] = entity.isStoreReaded;
  data['isOnshelfReaded'] = entity.isOnshelfReaded;
  data['skuName'] = entity.skuName;
  data['typeCode'] = entity.typeCode;
  data['trackingNumberExist'] = entity.trackingNumberExist;
  data['isSigned'] = entity.isSigned;
  data['store'] = entity.store?.toJson();
  data['onshelfStore'] = entity.onshelfStore?.toJson();
  data['user'] = entity.user?.toJson();
  data['afterSale'] = entity.afterSale;
  data['startDeliveryTime'] = entity.startDeliveryTime;
  data['endDeliveryTime'] = entity.endDeliveryTime;
  data['startPayTime'] = entity.startPayTime;
  data['endPayTime'] = entity.endPayTime;
  data['dueTime'] = entity.dueTime;
  data['beginTime'] = entity.beginTime;
  data['afterSaleStatus'] = entity.afterSaleStatus;
  data['payStatus'] = entity.payStatus;
  data['customerTaskStatus'] = entity.customerTaskStatus;
  data['storeTaskStatus'] = entity.storeTaskStatus;
  data['customerBeforeAfterSale'] = entity.customerBeforeAfterSale;
  data['storeBeforeAfterSale'] = entity.storeBeforeAfterSale;
  data['finishedTime'] = entity.finishedTime;
  data['infoJson'] = entity.infoJson;
  data['createdTime'] = entity.createdTime;
  data['remarks'] = entity.remarks;
  data['productCode'] = entity.productCode;
  data['skuProperties'] = entity.skuProperties;
  data['onshelfCode'] = entity.onshelfCode;
  data['orderAfter'] = entity.orderAfter;
  data['coupons'] = entity.coupons;
  data['channelProductPrice'] = entity.channelProductPrice;
  data['agentEventPrice'] = entity.agentEventPrice;
  data['agentEventRetailProfit'] = entity.agentEventRetailProfit;
  data['shelfEventRetailProfit'] = entity.shelfEventRetailProfit;
  data['typeCodeName'] = entity.typeCodeName;
  data['supplyPrice'] = entity.supplyPrice;
  data['totalPriceYuan'] = entity.totalPriceYuan;
  data['carriageYuan'] = entity.carriageYuan;
  data['priceYuan'] = entity.priceYuan;
  data['damagePriceYuan'] = entity.damagePriceYuan;
  return data;
}

orderInfoProfitStoreFromJson(
    OrderInfoProfitStore data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = json['bgUrls'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'] is String
        ? int.tryParse(json['userId'])
        : json['userId'].toInt();
  }
  return data;
}

Map<String, dynamic> orderInfoProfitStoreToJson(OrderInfoProfitStore entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['bgUrls'] = entity.bgUrls;
  data['name'] = entity.name;
  data['id'] = entity.id;
  data['userId'] = entity.userId;
  return data;
}

orderInfoProfitOnshelfStoreFromJson(
    OrderInfoProfitOnshelfStore data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = json['bgUrls'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'] is String
        ? int.tryParse(json['userId'])
        : json['userId'].toInt();
  }
  return data;
}

Map<String, dynamic> orderInfoProfitOnshelfStoreToJson(
    OrderInfoProfitOnshelfStore entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['bgUrls'] = entity.bgUrls;
  data['name'] = entity.name;
  data['id'] = entity.id;
  data['userId'] = entity.userId;
  return data;
}

orderInfoProfitUserFromJson(
    OrderInfoProfitUser data, Map<String, dynamic> json) {
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['nickname'] != null) {
    data.nickname = json['nickname'].toString();
  }
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  return data;
}

Map<String, dynamic> orderInfoProfitUserToJson(OrderInfoProfitUser entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['headimg'] = entity.headimg;
  data['phone'] = entity.phone;
  data['nickname'] = entity.nickname;
  data['id'] = entity.id;
  return data;
}
