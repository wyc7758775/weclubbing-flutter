import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';

orderInfoEntityFromJson(OrderInfoEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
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
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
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
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['store'] != null) {
    data.store = OrderInfoStore().fromJson(json['store']);
  }
  if (json['onshelfStore'] != null) {
    data.onshelfStore = OrderInfoOnshelfStore().fromJson(json['onshelfStore']);
  }
  if (json['user'] != null) {
    data.user = OrderInfoUser().fromJson(json['user']);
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
  if (json['carriageBatchCode'] != null) {
    data.carriageBatchCode = json['carriageBatchCode'];
  }
  if (json['trackingNumberExist'] != null) {
    data.trackingNumberExist = json['trackingNumberExist'];
  }
  if (json['endPayTime'] != null) {
    data.endPayTime = json['endPayTime'] is String
        ? int.tryParse(json['endPayTime'])
        : json['endPayTime'].toInt();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'];
  }
  if (json['payMode'] != null) {
    data.payMode = json['payMode'].toString();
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
  if (json['variables'] != null) {
    data.variables = (json['variables'] as List)
        .map((v) => OrderInfoVariables().fromJson(v))
        .toList();
  }
  if (json['items'] != null) {
    data.items = (json['items'] as List)
        .map((v) => OrderInfoItems().fromJson(v))
        .toList();
  }
  if (json['isSigned'] != null) {
    data.isSigned = json['isSigned'] is String
        ? int.tryParse(json['isSigned'])
        : json['isSigned'].toInt();
  }
  if (json['payStatus'] != null) {
    data.payStatus = json['payStatus'] is String
        ? int.tryParse(json['payStatus'])
        : json['payStatus'].toInt();
  }
  if (json['startTime'] != null) {
    data.startTime = json['startTime'] is String
        ? int.tryParse(json['startTime'])
        : json['startTime'].toInt();
  }
  if (json['eventAddress'] != null) {
    data.eventAddress = json['eventAddress'].toString();
  }
  if (json['eventLng'] != null) {
    data.eventLng = json['eventLng'] is String
        ? double.tryParse(json['eventLng'])
        : json['eventLng'].toDouble();
  }
  if (json['eventLat'] != null) {
    data.eventLat = json['eventLat'] is String
        ? double.tryParse(json['eventLat'])
        : json['eventLat'].toDouble();
  }
  if (json['payPrice'] != null) {
    data.payPrice = json['payPrice'] is String
        ? int.tryParse(json['payPrice'])
        : json['payPrice'].toInt();
  }
  if (json['refUserCode'] != null) {
    data.refUserCode = json['refUserCode'];
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['product'] != null) {
    data.product = OrderInfoProduct().fromJson(json['product']);
  }
  if (json['activityInfo'] != null) {
    data.activityInfo = json['activityInfo'];
  }
  if (json['isSignedEnum'] != null) {
    data.isSignedEnum = json['isSignedEnum'].toString();
  }
  return data;
}

Map<String, dynamic> orderInfoEntityToJson(OrderInfoEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['storeCode'] = entity.storeCode;
  data['onshelfStoreCode'] = entity.onshelfStoreCode;
  data['userCode'] = entity.userCode;
  data['status'] = entity.status;
  data['totalPrice'] = entity.totalPrice;
  data['carriage'] = entity.carriage;
  data['count'] = entity.count;
  data['store'] = entity.store?.toJson();
  data['onshelfStore'] = entity.onshelfStore?.toJson();
  data['user'] = entity.user?.toJson();
  data['address'] = entity.address;
  data['linkman'] = entity.linkman;
  data['phone'] = entity.phone;
  data['addressType'] = entity.addressType;
  data['customerOrderMemo'] = entity.customerOrderMemo;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['dueTime'] = entity.dueTime;
  data['beginTime'] = entity.beginTime;
  data['carriageBatchCode'] = entity.carriageBatchCode;
  data['trackingNumberExist'] = entity.trackingNumberExist;
  data['endPayTime'] = entity.endPayTime;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['payMode'] = entity.payMode;
  data['startDeliveryTime'] = entity.startDeliveryTime;
  data['endDeliveryTime'] = entity.endDeliveryTime;
  data['variables'] = entity.variables?.map((v) => v.toJson())?.toList();
  data['items'] = entity.items?.map((v) => v.toJson())?.toList();
  data['isSigned'] = entity.isSigned;
  data['payStatus'] = entity.payStatus;
  data['startTime'] = entity.startTime;
  data['eventAddress'] = entity.eventAddress;
  data['eventLng'] = entity.eventLng;
  data['eventLat'] = entity.eventLat;
  data['payPrice'] = entity.payPrice;
  data['refUserCode'] = entity.refUserCode;
  data['productCode'] = entity.productCode;
  data['product'] = entity.product?.toJson();
  data['activityInfo'] = entity.activityInfo;
  data['isSignedEnum'] = entity.isSignedEnum;
  return data;
}

orderInfoStoreFromJson(OrderInfoStore data, Map<String, dynamic> json) {
  if (json['storeAddr'] != null) {
    data.storeAddr = json['storeAddr'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = (json['bgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['storePhone'] != null) {
    data.storePhone = json['storePhone'].toString();
  }
  if (json['storeLat'] != null) {
    data.storeLat = json['storeLat'] is String
        ? double.tryParse(json['storeLat'])
        : json['storeLat'].toDouble();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['storeMerchantType'] != null) {
    data.storeMerchantType = json['storeMerchantType'].toString();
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
  if (json['storeLng'] != null) {
    data.storeLng = json['storeLng'] is String
        ? double.tryParse(json['storeLng'])
        : json['storeLng'].toDouble();
  }
  return data;
}

Map<String, dynamic> orderInfoStoreToJson(OrderInfoStore entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['storeAddr'] = entity.storeAddr;
  data['code'] = entity.code;
  data['bgUrls'] = entity.bgUrls;
  data['storePhone'] = entity.storePhone;
  data['storeLat'] = entity.storeLat;
  data['name'] = entity.name;
  data['storeMerchantType'] = entity.storeMerchantType;
  data['id'] = entity.id;
  data['userId'] = entity.userId;
  data['storeLng'] = entity.storeLng;
  return data;
}

orderInfoOnshelfStoreFromJson(
    OrderInfoOnshelfStore data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = (json['bgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['onshelfStoreLng'] != null) {
    data.onshelfStoreLng = json['onshelfStoreLng'] is String
        ? double.tryParse(json['onshelfStoreLng'])
        : json['onshelfStoreLng'].toDouble();
  }
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['onshelfStoreLat'] != null) {
    data.onshelfStoreLat = json['onshelfStoreLat'] is String
        ? double.tryParse(json['onshelfStoreLat'])
        : json['onshelfStoreLat'].toDouble();
  }
  if (json['onshelfMerchantType'] != null) {
    data.onshelfMerchantType = json['onshelfMerchantType'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'] is String
        ? int.tryParse(json['userId'])
        : json['userId'].toInt();
  }
  if (json['onshelfStoreAddr'] != null) {
    data.onshelfStoreAddr = json['onshelfStoreAddr'].toString();
  }
  return data;
}

Map<String, dynamic> orderInfoOnshelfStoreToJson(OrderInfoOnshelfStore entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['headimg'] = entity.headimg;
  data['phone'] = entity.phone;
  data['bgUrls'] = entity.bgUrls;
  data['name'] = entity.name;
  data['onshelfStoreLng'] = entity.onshelfStoreLng;
  data['id'] = entity.id;
  data['onshelfStoreLat'] = entity.onshelfStoreLat;
  data['onshelfMerchantType'] = entity.onshelfMerchantType;
  data['userId'] = entity.userId;
  data['onshelfStoreAddr'] = entity.onshelfStoreAddr;
  return data;
}

orderInfoUserFromJson(OrderInfoUser data, Map<String, dynamic> json) {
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

Map<String, dynamic> orderInfoUserToJson(OrderInfoUser entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['headimg'] = entity.headimg;
  data['phone'] = entity.phone;
  data['nickname'] = entity.nickname;
  data['id'] = entity.id;
  return data;
}

orderInfoVariablesFromJson(OrderInfoVariables data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['orderCode'] != null) {
    data.orderCode = json['orderCode'].toString();
  }
  if (json['keyName'] != null) {
    data.keyName = json['keyName'].toString();
  }
  if (json['value'] != null) {
    data.value = json['value'].toString();
  }
  if (json['keyNameEnum'] != null) {
    data.keyNameEnum = json['keyNameEnum'].toString();
  }
  if (json['keyNameName'] != null) {
    data.keyNameName = json['keyNameName'].toString();
  }
  return data;
}

Map<String, dynamic> orderInfoVariablesToJson(OrderInfoVariables entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['orderCode'] = entity.orderCode;
  data['keyName'] = entity.keyName;
  data['value'] = entity.value;
  data['keyNameEnum'] = entity.keyNameEnum;
  data['keyNameName'] = entity.keyNameName;
  return data;
}

orderInfoItemsFromJson(OrderInfoItems data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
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
    data.productFileUrl = json['productFileUrl'];
  }
  if (json['productFileUrls'] != null) {
    data.productFileUrls = (json['productFileUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['sourceType'] != null) {
    data.sourceType = json['sourceType'].toString();
  }
  if (json['infoJson'] != null) {
    data.infoJson = json['infoJson'];
  }
  if (json['supplyPrice'] != null) {
    data.supplyPrice = json['supplyPrice'].toString();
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
    data.eventFileUrl = json['eventFileUrl'];
  }
  if (json['eventFileUrls'] != null) {
    data.eventFileUrls = (json['eventFileUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['num'] != null) {
    data.num =
        json['num'] is String ? int.tryParse(json['num']) : json['num'].toInt();
  }
  if (json['totalPrice'] != null) {
    data.totalPrice = json['totalPrice'] is String
        ? int.tryParse(json['totalPrice'])
        : json['totalPrice'].toInt();
  }
  if (json['discountsAmount'] != null) {
    data.discountsAmount = json['discountsAmount'] is String
        ? int.tryParse(json['discountsAmount'])
        : json['discountsAmount'].toInt();
  }
  if (json['skuName'] != null) {
    data.skuName = json['skuName'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['returnAble'] != null) {
    data.returnAble = json['returnAble'] is String
        ? int.tryParse(json['returnAble'])
        : json['returnAble'].toInt();
  }
  if (json['damagePrice'] != null) {
    data.damagePrice = json['damagePrice'] is String
        ? int.tryParse(json['damagePrice'])
        : json['damagePrice'].toInt();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['afterSale'] != null) {
    data.afterSale = OrderInfoItemsAfterSale().fromJson(json['afterSale']);
  }
  if (json['coupons'] != null) {
    data.coupons = (json['coupons'] as List)
        .map((v) => OrderInfoItemsCoupons().fromJson(v))
        .toList();
  }
  if (json['eventAddress'] != null) {
    data.eventAddress = json['eventAddress'];
  }
  if (json['eventLat'] != null) {
    data.eventLat = json['eventLat'];
  }
  if (json['eventLng'] != null) {
    data.eventLng = json['eventLng'];
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['finishMemo'] != null) {
    data.finishMemo = json['finishMemo'];
  }
  if (json['balanceAmount'] != null) {
    data.balanceAmount = json['balanceAmount'] is String
        ? int.tryParse(json['balanceAmount'])
        : json['balanceAmount'].toInt();
  }
  if (json['autoFinishTime'] != null) {
    data.autoFinishTime = json['autoFinishTime'] is String
        ? int.tryParse(json['autoFinishTime'])
        : json['autoFinishTime'].toInt();
  }
  if (json['remarks'] != null) {
    data.remarks = json['remarks'];
  }
  if (json['orderAfter'] != null) {
    data.orderAfter = OrderInfoItemsOrderAfter().fromJson(json['orderAfter']);
  }
  if (json['logisticsInfo'] != null) {
    data.logisticsInfo =
        OrderInfoItemsLogisticsInfo().fromJson(json['logisticsInfo']);
  }
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'].toString();
  }
  if (json['userProvinceCode'] != null) {
    data.userProvinceCode = json['userProvinceCode'].toString();
  }
  if (json['payPrice'] != null) {
    data.payPrice = json['payPrice'] is String
        ? int.tryParse(json['payPrice'])
        : json['payPrice'].toInt();
  }
  return data;
}

Map<String, dynamic> orderInfoItemsToJson(OrderInfoItems entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['productCode'] = entity.productCode;
  data['productTypeCode'] = entity.productTypeCode;
  data['productName'] = entity.productName;
  data['productDescription'] = entity.productDescription;
  data['productFileUrl'] = entity.productFileUrl;
  data['productFileUrls'] = entity.productFileUrls;
  data['sourceType'] = entity.sourceType;
  data['infoJson'] = entity.infoJson;
  data['supplyPrice'] = entity.supplyPrice;
  data['eventCode'] = entity.eventCode;
  data['eventTypeCode'] = entity.eventTypeCode;
  data['eventTitle'] = entity.eventTitle;
  data['eventDescription'] = entity.eventDescription;
  data['eventFileUrl'] = entity.eventFileUrl;
  data['eventFileUrls'] = entity.eventFileUrls;
  data['num'] = entity.num;
  data['totalPrice'] = entity.totalPrice;
  data['discountsAmount'] = entity.discountsAmount;
  data['skuName'] = entity.skuName;
  data['typeCode'] = entity.typeCode;
  data['returnAble'] = entity.returnAble;
  data['damagePrice'] = entity.damagePrice;
  data['price'] = entity.price;
  data['afterSale'] = entity.afterSale?.toJson();
  data['coupons'] = entity.coupons?.map((v) => v.toJson())?.toList();
  data['eventAddress'] = entity.eventAddress;
  data['eventLat'] = entity.eventLat;
  data['eventLng'] = entity.eventLng;
  data['status'] = entity.status;
  data['finishMemo'] = entity.finishMemo;
  data['balanceAmount'] = entity.balanceAmount;
  data['autoFinishTime'] = entity.autoFinishTime;
  data['remarks'] = entity.remarks;
  data['orderAfter'] = entity.orderAfter?.toJson();
  data['logisticsInfo'] = entity.logisticsInfo?.toJson();
  data['skuProperties'] = entity.skuProperties;
  data['userProvinceCode'] = entity.userProvinceCode;
  data['payPrice'] = entity.payPrice;
  return data;
}

orderInfoItemsCouponsFromJson(
    OrderInfoItemsCoupons data, Map<String, dynamic> json) {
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
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  if (json['userNickname'] != null) {
    data.userNickname = json['userNickname'];
  }
  if (json['eventCode'] != null) {
    data.eventCode = json['eventCode'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['customerOrderCode'] != null) {
    data.customerOrderCode = json['customerOrderCode'].toString();
  }
  if (json['isVisible'] != null) {
    data.isVisible = json['isVisible'] is String
        ? int.tryParse(json['isVisible'])
        : json['isVisible'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['startTime'] != null) {
    data.startTime = json['startTime'] is String
        ? int.tryParse(json['startTime'])
        : json['startTime'].toInt();
  }
  if (json['endTime'] != null) {
    data.endTime = json['endTime'] is String
        ? int.tryParse(json['endTime'])
        : json['endTime'].toInt();
  }
  if (json['value'] != null) {
    data.value = json['value'] is String
        ? int.tryParse(json['value'])
        : json['value'].toInt();
  }
  if (json['operation'] != null) {
    data.operation = json['operation'].toString();
  }
  if (json['minPrice'] != null) {
    data.minPrice = json['minPrice'] is String
        ? int.tryParse(json['minPrice'])
        : json['minPrice'].toInt();
  }
  if (json['typeCount'] != null) {
    data.typeCount = json['typeCount'] is String
        ? int.tryParse(json['typeCount'])
        : json['typeCount'].toInt();
  }
  if (json['skuProperties'] != null) {
    data.skuProperties = json['skuProperties'].toString();
  }
  if (json['onshelfCode'] != null) {
    data.onshelfCode = json['onshelfCode'].toString();
  }
  if (json['batchCode'] != null) {
    data.batchCode = json['batchCode'];
  }
  if (json['cartCode'] != null) {
    data.cartCode = json['cartCode'];
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['operationEnum'] != null) {
    data.operationEnum = json['operationEnum'].toString();
  }
  if (json['valueYuan'] != null) {
    data.valueYuan = json['valueYuan'] is String
        ? int.tryParse(json['valueYuan'])
        : json['valueYuan'].toInt();
  }
  if (json['statusStr'] != null) {
    data.statusStr = json['statusStr'].toString();
  }
  return data;
}

Map<String, dynamic> orderInfoItemsCouponsToJson(OrderInfoItemsCoupons entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['userCode'] = entity.userCode;
  data['userNickname'] = entity.userNickname;
  data['eventCode'] = entity.eventCode;
  data['productCode'] = entity.productCode;
  data['storeCode'] = entity.storeCode;
  data['customerOrderCode'] = entity.customerOrderCode;
  data['isVisible'] = entity.isVisible;
  data['name'] = entity.name;
  data['typeCode'] = entity.typeCode;
  data['startTime'] = entity.startTime;
  data['endTime'] = entity.endTime;
  data['value'] = entity.value;
  data['operation'] = entity.operation;
  data['minPrice'] = entity.minPrice;
  data['typeCount'] = entity.typeCount;
  data['skuProperties'] = entity.skuProperties;
  data['onshelfCode'] = entity.onshelfCode;
  data['batchCode'] = entity.batchCode;
  data['cartCode'] = entity.cartCode;
  data['type'] = entity.type;
  data['typeCodeName'] = entity.typeCodeName;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['operationEnum'] = entity.operationEnum;
  data['valueYuan'] = entity.valueYuan;
  data['statusStr'] = entity.statusStr;
  return data;
}

orderInfoItemsAfterSaleFromJson(
    OrderInfoItemsAfterSale data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['replys'] != null) {
    data.replys = (json['replys'] as List)
        .map((v) => OrderInfoItemsAfterSaleEntity().fromJson(v))
        .toList();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> orderInfoItemsAfterSaleToJson(
    OrderInfoItemsAfterSale entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['replys'] = entity.replys?.map((v) => v.toJson())?.toList();
  data['createdTime'] = entity.createdTime;
  data['title'] = entity.title;
  data['status'] = entity.status;
  data['typeCode'] = entity.typeCode;
  data['description'] = entity.description;
  data['url'] = entity.url;
  return data;
}

orderInfoItemsAfterSaleEntityFromJson(
    OrderInfoItemsAfterSaleEntity data, Map<String, dynamic> json) {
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
  if (json['afterSaleCode'] != null) {
    data.afterSaleCode = json['afterSaleCode'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  if (json['user'] != null) {
    data.user = OrderInfoItemsAfterSaleUser().fromJson(json['user']);
  }
  if (json['content'] != null) {
    data.content = json['content'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'];
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['typeCodeName'] != null) {
    data.typeCodeName = json['typeCodeName'].toString();
  }
  if (json['urls'] != null) {
    data.urls =
        (json['urls'] as List).map((v) => v.toString()).toList().cast<String>();
  }
  if (json['contentVars'] != null) {
    data.contentVars = (json['contentVars'] as List)
        .map((v) => OrderInfoItemsAfterSaleContentVars().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> orderInfoItemsAfterSaleEntityToJson(
    OrderInfoItemsAfterSaleEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['afterSaleCode'] = entity.afterSaleCode;
  data['typeCode'] = entity.typeCode;
  data['userCode'] = entity.userCode;
  data['user'] = entity.user?.toJson();
  data['content'] = entity.content;
  data['url'] = entity.url;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['typeCodeName'] = entity.typeCodeName;
  data['urls'] = entity.urls;
  data['contentVars'] = entity.contentVars?.map((v) => v.toJson())?.toList();
  return data;
}

orderInfoItemsAfterSaleUserFromJson(
    OrderInfoItemsAfterSaleUser data, Map<String, dynamic> json) {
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
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['sex'] != null) {
    data.sex = json['sex'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['email'] != null) {
    data.email = json['email'];
  }
  if (json['birthday'] != null) {
    data.birthday = json['birthday'] is String
        ? int.tryParse(json['birthday'])
        : json['birthday'].toInt();
  }
  if (json['username'] != null) {
    data.username = json['username'].toString();
  }
  if (json['credentials'] != null) {
    data.credentials = json['credentials'].toString();
  }
  if (json['creatorId'] != null) {
    data.creatorId = json['creatorId'];
  }
  if (json['sno'] != null) {
    data.sno = json['sno'].toString();
  }
  if (json['nickname'] != null) {
    data.nickname = json['nickname'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['cityId'] != null) {
    data.cityId = json['cityId'] is String
        ? int.tryParse(json['cityId'])
        : json['cityId'].toInt();
  }
  if (json['cityName'] != null) {
    data.cityName = json['cityName'];
  }
  if (json['vip'] != null) {
    data.vip = json['vip'].toString();
  }
  if (json['creditD'] != null) {
    data.creditD = json['creditD'].toString();
  }
  if (json['creditS'] != null) {
    data.creditS = json['creditS'].toString();
  }
  if (json['lvD'] != null) {
    data.lvD = json['lvD'].toString();
  }
  if (json['lvS'] != null) {
    data.lvS = json['lvS'].toString();
  }
  if (json['ratio'] != null) {
    data.ratio = json['ratio'] is String
        ? int.tryParse(json['ratio'])
        : json['ratio'].toInt();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['inviteCode'] != null) {
    data.inviteCode = json['inviteCode'].toString();
  }
  if (json['intro'] != null) {
    data.intro = json['intro'].toString();
  }
  if (json['locationName'] != null) {
    data.locationName = json['locationName'].toString();
  }
  if (json['locationAddr'] != null) {
    data.locationAddr = json['locationAddr'].toString();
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
  if (json['dis'] != null) {
    data.dis =
        json['dis'] is String ? int.tryParse(json['dis']) : json['dis'].toInt();
  }
  if (json['certList'] != null) {
    data.certList = json['certList'];
  }
  if (json['bgUrl'] != null) {
    data.bgUrl = json['bgUrl'];
  }
  if (json['bgFileUrls'] != null) {
    data.bgFileUrls = json['bgFileUrls'];
  }
  if (json['score'] != null) {
    data.score = json['score'] is String
        ? int.tryParse(json['score'])
        : json['score'].toInt();
  }
  if (json['commentTags'] != null) {
    data.commentTags = json['commentTags'];
  }
  if (json['unionid'] != null) {
    data.unionid = json['unionid'].toString();
  }
  if (json['wxmlOpenId'] != null) {
    data.wxmlOpenId = json['wxmlOpenId'].toString();
  }
  if (json['appOpenId'] != null) {
    data.appOpenId = json['appOpenId'].toString();
  }
  if (json['jsapiOpenId'] != null) {
    data.jsapiOpenId = json['jsapiOpenId'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['smsRemind'] != null) {
    data.smsRemind = json['smsRemind'] is String
        ? int.tryParse(json['smsRemind'])
        : json['smsRemind'].toInt();
  }
  if (json['promoter'] != null) {
    data.promoter = json['promoter'] is String
        ? int.tryParse(json['promoter'])
        : json['promoter'].toInt();
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  if (json['principalId'] != null) {
    data.principalId = json['principalId'].toString();
  }
  if (json['nameWithNicknameWithPhone'] != null) {
    data.nameWithNicknameWithPhone =
        json['nameWithNicknameWithPhone'].toString();
  }
  if (json['nameWithPhone'] != null) {
    data.nameWithPhone = json['nameWithPhone'].toString();
  }
  if (json['mobile'] != null) {
    data.mobile = json['mobile'].toString();
  }
  if (json['nameWithNickname'] != null) {
    data.nameWithNickname = json['nameWithNickname'].toString();
  }
  if (json['principal'] != null) {
    data.principal = json['principal'].toString();
  }
  if (json['disable'] != null) {
    data.disable = json['disable'];
  }
  if (json['enable'] != null) {
    data.enable = json['enable'];
  }
  if (json['locked'] != null) {
    data.locked = json['locked'];
  }
  return data;
}

Map<String, dynamic> orderInfoItemsAfterSaleUserToJson(
    OrderInfoItemsAfterSaleUser entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['name'] = entity.name;
  data['sex'] = entity.sex;
  data['phone'] = entity.phone;
  data['headimg'] = entity.headimg;
  data['email'] = entity.email;
  data['birthday'] = entity.birthday;
  data['username'] = entity.username;
  data['credentials'] = entity.credentials;
  data['creatorId'] = entity.creatorId;
  data['sno'] = entity.sno;
  data['nickname'] = entity.nickname;
  data['code'] = entity.code;
  data['cityId'] = entity.cityId;
  data['cityName'] = entity.cityName;
  data['vip'] = entity.vip;
  data['creditD'] = entity.creditD;
  data['creditS'] = entity.creditS;
  data['lvD'] = entity.lvD;
  data['lvS'] = entity.lvS;
  data['ratio'] = entity.ratio;
  data['sort'] = entity.sort;
  data['inviteCode'] = entity.inviteCode;
  data['intro'] = entity.intro;
  data['locationName'] = entity.locationName;
  data['locationAddr'] = entity.locationAddr;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['dis'] = entity.dis;
  data['certList'] = entity.certList;
  data['bgUrl'] = entity.bgUrl;
  data['bgFileUrls'] = entity.bgFileUrls;
  data['score'] = entity.score;
  data['commentTags'] = entity.commentTags;
  data['unionid'] = entity.unionid;
  data['wxmlOpenId'] = entity.wxmlOpenId;
  data['appOpenId'] = entity.appOpenId;
  data['jsapiOpenId'] = entity.jsapiOpenId;
  data['merchantType'] = entity.merchantType;
  data['smsRemind'] = entity.smsRemind;
  data['promoter'] = entity.promoter;
  data['promoterCode'] = entity.promoterCode;
  data['principalId'] = entity.principalId;
  data['nameWithNicknameWithPhone'] = entity.nameWithNicknameWithPhone;
  data['nameWithPhone'] = entity.nameWithPhone;
  data['mobile'] = entity.mobile;
  data['nameWithNickname'] = entity.nameWithNickname;
  data['principal'] = entity.principal;
  data['disable'] = entity.disable;
  data['enable'] = entity.enable;
  data['locked'] = entity.locked;
  return data;
}

orderInfoItemsAfterSaleContentVarsFromJson(
    OrderInfoItemsAfterSaleContentVars data, Map<String, dynamic> json) {
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['value'] != null) {
    data.value = json['value'].toString();
  }
  if (json['key'] != null) {
    data.key = json['key'].toString();
  }
  return data;
}

Map<String, dynamic> orderInfoItemsAfterSaleContentVarsToJson(
    OrderInfoItemsAfterSaleContentVars entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['name'] = entity.name;
  data['value'] = entity.value;
  data['key'] = entity.key;
  return data;
}

orderInfoItemsOrderAfterFromJson(
    OrderInfoItemsOrderAfter data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['orderCode'] != null) {
    data.orderCode = json['orderCode'].toString();
  }
  if (json['isOfflinePay'] != null) {
    data.isOfflinePay = json['isOfflinePay'] is String
        ? int.tryParse(json['isOfflinePay'])
        : json['isOfflinePay'].toInt();
  }
  if (json['retailPrice'] != null) {
    data.retailPrice = json['retailPrice'] is String
        ? int.tryParse(json['retailPrice'])
        : json['retailPrice'].toInt();
  }
  if (json['sharePartnerBonus'] != null) {
    data.sharePartnerBonus = json['sharePartnerBonus'] is String
        ? int.tryParse(json['sharePartnerBonus'])
        : json['sharePartnerBonus'].toInt();
  }
  if (json['causePartnerBonus'] != null) {
    data.causePartnerBonus = json['causePartnerBonus'] is String
        ? int.tryParse(json['causePartnerBonus'])
        : json['causePartnerBonus'].toInt();
  }
  if (json['channelProductPrice'] != null) {
    data.channelProductPrice = json['channelProductPrice'] is String
        ? int.tryParse(json['channelProductPrice'])
        : json['channelProductPrice'].toInt();
  }
  if (json['shareholderBonusPrice'] != null) {
    data.shareholderBonusPrice = json['shareholderBonusPrice'] is String
        ? int.tryParse(json['shareholderBonusPrice'])
        : json['shareholderBonusPrice'].toInt();
  }
  if (json['consignorBonusPrice'] != null) {
    data.consignorBonusPrice = json['consignorBonusPrice'] is String
        ? int.tryParse(json['consignorBonusPrice'])
        : json['consignorBonusPrice'].toInt();
  }
  return data;
}

Map<String, dynamic> orderInfoItemsOrderAfterToJson(
    OrderInfoItemsOrderAfter entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['orderCode'] = entity.orderCode;
  data['isOfflinePay'] = entity.isOfflinePay;
  data['retailPrice'] = entity.retailPrice;
  data['sharePartnerBonus'] = entity.sharePartnerBonus;
  data['causePartnerBonus'] = entity.causePartnerBonus;
  data['channelProductPrice'] = entity.channelProductPrice;
  data['shareholderBonusPrice'] = entity.shareholderBonusPrice;
  data['consignorBonusPrice'] = entity.consignorBonusPrice;
  return data;
}

orderInfoItemsLogisticsInfoFromJson(
    OrderInfoItemsLogisticsInfo data, Map<String, dynamic> json) {
  if (json['isArrival'] != null) {
    data.isArrival = json['isArrival'].toString();
  }
  if (json['carriagePrice'] != null) {
    data.carriagePrice = json['carriagePrice'] is String
        ? int.tryParse(json['carriagePrice'])
        : json['carriagePrice'].toInt();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['tips'] != null) {
    data.tips = json['tips'].toString();
  }
  return data;
}

Map<String, dynamic> orderInfoItemsLogisticsInfoToJson(
    OrderInfoItemsLogisticsInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['isArrival'] = entity.isArrival;
  data['carriagePrice'] = entity.carriagePrice;
  data['tag'] = entity.tag;
  data['type'] = entity.type;
  data['tips'] = entity.tips;
  return data;
}

orderInfoProductFromJson(OrderInfoProduct data, Map<String, dynamic> json) {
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
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['store'] != null) {
    data.store = OrderInfoProductStore().fromJson(json['store']);
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['fileJson'] != null) {
    data.fileJson = json['fileJson'].toString();
  }
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? int.tryParse(json['price'])
        : json['price'].toInt();
  }
  if (json['unit'] != null) {
    data.unit = json['unit'];
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['numPerUser'] != null) {
    data.numPerUser = json['numPerUser'] is String
        ? int.tryParse(json['numPerUser'])
        : json['numPerUser'].toInt();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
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
    data.skuProperties = json['skuProperties'];
  }
  if (json['skuName'] != null) {
    data.skuName = json['skuName'];
  }
  if (json['delayHours'] != null) {
    data.delayHours = json['delayHours'] is String
        ? int.tryParse(json['delayHours'])
        : json['delayHours'].toInt();
  }
  if (json['skus'] != null) {
    data.skus = (json['skus'] as List)
        .map((v) => OrderInfoProductSkus().fromJson(v))
        .toList();
  }
  if (json['startTime'] != null) {
    data.startTime = json['startTime'] is String
        ? int.tryParse(json['startTime'])
        : json['startTime'].toInt();
  }
  if (json['endTime'] != null) {
    data.endTime = json['endTime'] is String
        ? int.tryParse(json['endTime'])
        : json['endTime'].toInt();
  }
  if (json['sourceType'] != null) {
    data.sourceType = json['sourceType'].toString();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['draft'] != null) {
    data.draft = json['draft'] is String
        ? int.tryParse(json['draft'])
        : json['draft'].toInt();
  }
  if (json['isDraftReaded'] != null) {
    data.isDraftReaded = json['isDraftReaded'] is String
        ? int.tryParse(json['isDraftReaded'])
        : json['isDraftReaded'].toInt();
  }
  if (json['variables'] != null) {
    data.variables =
        (json['variables'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'];
  }
  if (json['autoAgent'] != null) {
    data.autoAgent = json['autoAgent'] is String
        ? int.tryParse(json['autoAgent'])
        : json['autoAgent'].toInt();
  }
  if (json['agentNum'] != null) {
    data.agentNum = json['agentNum'] is String
        ? int.tryParse(json['agentNum'])
        : json['agentNum'].toInt();
  }
  if (json['onshelfNum'] != null) {
    data.onshelfNum = json['onshelfNum'] is String
        ? int.tryParse(json['onshelfNum'])
        : json['onshelfNum'].toInt();
  }
  if (json['agented'] != null) {
    data.agented = json['agented'];
  }
  if (json['currentAuditProductSub'] != null) {
    data.currentAuditProductSub = json['currentAuditProductSub'];
  }
  if (json['logistictempCode'] != null) {
    data.logistictempCode = json['logistictempCode'];
  }
  if (json['orderLogisticsTemple'] != null) {
    data.orderLogisticsTemple = json['orderLogisticsTemple'];
  }
  if (json['agentUnreaded'] != null) {
    data.agentUnreaded = json['agentUnreaded'] is String
        ? int.tryParse(json['agentUnreaded'])
        : json['agentUnreaded'].toInt();
  }
  if (json['categoryCodes'] != null) {
    data.categoryCodes =
        (json['categoryCodes'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['introduce'] != null) {
    data.introduce = json['introduce'].toString();
  }
  if (json['isLockSku'] != null) {
    data.isLockSku = json['isLockSku'] is String
        ? int.tryParse(json['isLockSku'])
        : json['isLockSku'].toInt();
  }
  if (json['isLockInrewardBonus'] != null) {
    data.isLockInrewardBonus = json['isLockInrewardBonus'] is String
        ? int.tryParse(json['isLockInrewardBonus'])
        : json['isLockInrewardBonus'].toInt();
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'] is String
        ? int.tryParse(json['createdUserId'])
        : json['createdUserId'].toInt();
  }
  if (json['createdUserName'] != null) {
    data.createdUserName = json['createdUserName'];
  }
  if (json['sellOut'] != null) {
    data.sellOut = json['sellOut'] is String
        ? int.tryParse(json['sellOut'])
        : json['sellOut'].toInt();
  }
  if (json['travelEventType'] != null) {
    data.travelEventType = json['travelEventType'];
  }
  if (json['houseEventCount'] != null) {
    data.houseEventCount = json['houseEventCount'] is String
        ? int.tryParse(json['houseEventCount'])
        : json['houseEventCount'].toInt();
  }
  if (json['estateProductInfo'] != null) {
    data.estateProductInfo = json['estateProductInfo'];
  }
  if (json['autoPushEventParam'] != null) {
    data.autoPushEventParam = json['autoPushEventParam'];
  }
  if (json['attach'] != null) {
    data.attach = json['attach'];
  }
  if (json['extendInfo'] != null) {
    data.extendInfo = json['extendInfo'];
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['sourceAgentList'] != null) {
    data.sourceAgentList = json['sourceAgentList'];
  }
  if (json['attachSpec'] != null) {
    data.attachSpec = json['attachSpec'];
  }
  if (json['attachSpecList'] != null) {
    data.attachSpecList = json['attachSpecList'];
  }
  if (json['sourceTypeName'] != null) {
    data.sourceTypeName = json['sourceTypeName'].toString();
  }
  if (json['sourceTypeEnum'] != null) {
    data.sourceTypeEnum = json['sourceTypeEnum'].toString();
  }
  if (json['returnAbleEnum'] != null) {
    data.returnAbleEnum = json['returnAbleEnum'].toString();
  }
  if (json['autoDrawbackEnum'] != null) {
    data.autoDrawbackEnum = json['autoDrawbackEnum'].toString();
  }
  if (json['autoAgentEnum'] != null) {
    data.autoAgentEnum = json['autoAgentEnum'].toString();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['typeCodeEnum'] != null) {
    data.typeCodeEnum = json['typeCodeEnum'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'] is String
        ? int.tryParse(json['priceYuan'])
        : json['priceYuan'].toInt();
  }
  if (json['fileJsonObj'] != null) {
    data.fileJsonObj =
        OrderInfoProductFileJsonObj().fromJson(json['fileJsonObj']);
  }
  return data;
}

Map<String, dynamic> orderInfoProductToJson(OrderInfoProduct entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['storeCode'] = entity.storeCode;
  data['store'] = entity.store?.toJson();
  data['name'] = entity.name;
  data['description'] = entity.description;
  data['url'] = entity.url;
  data['fileJson'] = entity.fileJson;
  data['price'] = entity.price;
  data['unit'] = entity.unit;
  data['stock'] = entity.stock;
  data['numPerUser'] = entity.numPerUser;
  data['typeCode'] = entity.typeCode;
  data['autoFinishTime'] = entity.autoFinishTime;
  data['returnAble'] = entity.returnAble;
  data['autoDrawback'] = entity.autoDrawback;
  data['skuProperties'] = entity.skuProperties;
  data['skuName'] = entity.skuName;
  data['delayHours'] = entity.delayHours;
  data['skus'] = entity.skus?.map((v) => v.toJson())?.toList();
  data['startTime'] = entity.startTime;
  data['endTime'] = entity.endTime;
  data['sourceType'] = entity.sourceType;
  data['hidden'] = entity.hidden;
  data['draft'] = entity.draft;
  data['isDraftReaded'] = entity.isDraftReaded;
  data['variables'] = entity.variables;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['autoAgent'] = entity.autoAgent;
  data['agentNum'] = entity.agentNum;
  data['onshelfNum'] = entity.onshelfNum;
  data['agented'] = entity.agented;
  data['currentAuditProductSub'] = entity.currentAuditProductSub;
  data['logistictempCode'] = entity.logistictempCode;
  data['orderLogisticsTemple'] = entity.orderLogisticsTemple;
  data['agentUnreaded'] = entity.agentUnreaded;
  data['categoryCodes'] = entity.categoryCodes;
  data['introduce'] = entity.introduce;
  data['isLockSku'] = entity.isLockSku;
  data['isLockInrewardBonus'] = entity.isLockInrewardBonus;
  data['createdUserId'] = entity.createdUserId;
  data['createdUserName'] = entity.createdUserName;
  data['sellOut'] = entity.sellOut;
  data['travelEventType'] = entity.travelEventType;
  data['houseEventCount'] = entity.houseEventCount;
  data['estateProductInfo'] = entity.estateProductInfo;
  data['autoPushEventParam'] = entity.autoPushEventParam;
  data['attach'] = entity.attach;
  data['extendInfo'] = entity.extendInfo;
  data['sort'] = entity.sort;
  data['sourceAgentList'] = entity.sourceAgentList;
  data['attachSpec'] = entity.attachSpec;
  data['attachSpecList'] = entity.attachSpecList;
  data['sourceTypeName'] = entity.sourceTypeName;
  data['sourceTypeEnum'] = entity.sourceTypeEnum;
  data['returnAbleEnum'] = entity.returnAbleEnum;
  data['autoDrawbackEnum'] = entity.autoDrawbackEnum;
  data['autoAgentEnum'] = entity.autoAgentEnum;
  data['statusName'] = entity.statusName;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['priceYuan'] = entity.priceYuan;
  data['fileJsonObj'] = entity.fileJsonObj?.toJson();
  return data;
}

orderInfoProductStoreFromJson(
    OrderInfoProductStore data, Map<String, dynamic> json) {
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
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['checkInType'] != null) {
    data.checkInType = json['checkInType'].toString();
  }
  if (json['checkInFee'] != null) {
    data.checkInFee = json['checkInFee'] is String
        ? int.tryParse(json['checkInFee'])
        : json['checkInFee'].toInt();
  }
  if (json['checkInST'] != null) {
    data.checkInST = json['checkInST'] is String
        ? int.tryParse(json['checkInST'])
        : json['checkInST'].toInt();
  }
  if (json['checkInET'] != null) {
    data.checkInET = json['checkInET'] is String
        ? int.tryParse(json['checkInET'])
        : json['checkInET'].toInt();
  }
  if (json['channelType'] != null) {
    data.channelType = json['channelType'];
  }
  if (json['reason'] != null) {
    data.reason = json['reason'];
  }
  if (json['reasonUrl'] != null) {
    data.reasonUrl = json['reasonUrl'];
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['merchantTypeAudit'] != null) {
    data.merchantTypeAudit = json['merchantTypeAudit'];
  }
  if (json['merchantTypeAuditTime'] != null) {
    data.merchantTypeAuditTime = json['merchantTypeAuditTime'];
  }
  if (json['promoterId'] != null) {
    data.promoterId = json['promoterId'].toString();
  }
  if (json['promoterCT'] != null) {
    data.promoterCT = json['promoterCT'];
  }
  if (json['merchantCity'] != null) {
    data.merchantCity =
        OrderInfoProductStoreMerchantCity().fromJson(json['merchantCity']);
  }
  if (json['merchantProvince'] != null) {
    data.merchantProvince = json['merchantProvince'];
  }
  if (json['merchantArea'] != null) {
    data.merchantArea = json['merchantArea'];
  }
  if (json['merchantCityId'] != null) {
    data.merchantCityId = json['merchantCityId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['shortName'] != null) {
    data.shortName = json['shortName'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['hiddenPhone'] != null) {
    data.hiddenPhone = json['hiddenPhone'] is String
        ? int.tryParse(json['hiddenPhone'])
        : json['hiddenPhone'].toInt();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['bg'] != null) {
    data.bg = json['bg'].toString();
  }
  if (json['bgUrls'] != null) {
    data.bgUrls = (json['bgUrls'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['openingTime'] != null) {
    data.openingTime = json['openingTime'];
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
  if (json['intro'] != null) {
    data.intro = json['intro'];
  }
  if (json['userName'] != null) {
    data.userName = json['userName'].toString();
  }
  if (json['userNickname'] != null) {
    data.userNickname = json['userNickname'].toString();
  }
  if (json['userPhone'] != null) {
    data.userPhone = json['userPhone'].toString();
  }
  if (json['hot'] != null) {
    data.hot =
        json['hot'] is String ? int.tryParse(json['hot']) : json['hot'].toInt();
  }
  if (json['userHeadimg'] != null) {
    data.userHeadimg = json['userHeadimg'].toString();
  }
  if (json['hotRankLocal'] != null) {
    data.hotRankLocal = json['hotRankLocal'] is String
        ? int.tryParse(json['hotRankLocal'])
        : json['hotRankLocal'].toInt();
  }
  if (json['hotRankProvince'] != null) {
    data.hotRankProvince = json['hotRankProvince'] is String
        ? int.tryParse(json['hotRankProvince'])
        : json['hotRankProvince'].toInt();
  }
  if (json['hotRankCountry'] != null) {
    data.hotRankCountry = json['hotRankCountry'] is String
        ? int.tryParse(json['hotRankCountry'])
        : json['hotRankCountry'].toInt();
  }
  if (json['tagCode'] != null) {
    data.tagCode = json['tagCode'].toString();
  }
  if (json['tagName'] != null) {
    data.tagName = json['tagName'].toString();
  }
  if (json['tagNameBig'] != null) {
    data.tagNameBig = json['tagNameBig'].toString();
  }
  if (json['tagRankLocal'] != null) {
    data.tagRankLocal = json['tagRankLocal'] is String
        ? int.tryParse(json['tagRankLocal'])
        : json['tagRankLocal'].toInt();
  }
  if (json['tagRankProvince'] != null) {
    data.tagRankProvince = json['tagRankProvince'] is String
        ? int.tryParse(json['tagRankProvince'])
        : json['tagRankProvince'].toInt();
  }
  if (json['tagRankCountry'] != null) {
    data.tagRankCountry = json['tagRankCountry'] is String
        ? int.tryParse(json['tagRankCountry'])
        : json['tagRankCountry'].toInt();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['distance'] != null) {
    data.distance = json['distance'] is String
        ? int.tryParse(json['distance'])
        : json['distance'].toInt();
  }
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'].toString();
  }
  if (json['lookEachOther'] != null) {
    data.lookEachOther = json['lookEachOther'] is String
        ? int.tryParse(json['lookEachOther'])
        : json['lookEachOther'].toInt();
  }
  if (json['isFavorites'] != null) {
    data.isFavorites = json['isFavorites'] is String
        ? int.tryParse(json['isFavorites'])
        : json['isFavorites'].toInt();
  }
  if (json['favoritesUserId'] != null) {
    data.favoritesUserId = json['favoritesUserId'];
  }
  if (json['nature'] != null) {
    data.nature = json['nature'] is String
        ? int.tryParse(json['nature'])
        : json['nature'].toInt();
  }
  if (json['incharge'] != null) {
    data.incharge = json['incharge'].toString();
  }
  if (json['inchargePhone'] != null) {
    data.inchargePhone = json['inchargePhone'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['docs'] != null) {
    data.docs = json['docs'];
  }
  if (json['albumBg'] != null) {
    data.albumBg = json['albumBg'];
  }
  if (json['certified'] != null) {
    data.certified = json['certified'] is String
        ? int.tryParse(json['certified'])
        : json['certified'].toInt();
  }
  if (json['template'] != null) {
    data.template = json['template'];
  }
  if (json['templates'] != null) {
    data.templates = json['templates'];
  }
  if (json['offlinePayment'] != null) {
    data.offlinePayment = json['offlinePayment'] is String
        ? int.tryParse(json['offlinePayment'])
        : json['offlinePayment'].toInt();
  }
  if (json['trial'] != null) {
    data.trial = json['trial'] is String
        ? int.tryParse(json['trial'])
        : json['trial'].toInt();
  }
  if (json['trialET'] != null) {
    data.trialET = json['trialET'];
  }
  if (json['trialMerchant'] != null) {
    data.trialMerchant = json['trialMerchant'] is String
        ? int.tryParse(json['trialMerchant'])
        : json['trialMerchant'].toInt();
  }
  if (json['trialChannel'] != null) {
    data.trialChannel = json['trialChannel'] is String
        ? int.tryParse(json['trialChannel'])
        : json['trialChannel'].toInt();
  }
  if (json['trialUltimate'] != null) {
    data.trialUltimate = json['trialUltimate'] is String
        ? int.tryParse(json['trialUltimate'])
        : json['trialUltimate'].toInt();
  }
  if (json['trialDemotionMerchant'] != null) {
    data.trialDemotionMerchant = json['trialDemotionMerchant'] is String
        ? int.tryParse(json['trialDemotionMerchant'])
        : json['trialDemotionMerchant'].toInt();
  }
  if (json['trialDemotionChannel'] != null) {
    data.trialDemotionChannel = json['trialDemotionChannel'] is String
        ? int.tryParse(json['trialDemotionChannel'])
        : json['trialDemotionChannel'].toInt();
  }
  if (json['isLive'] != null) {
    data.isLive = json['isLive'];
  }
  if (json['recordingUrl'] != null) {
    data.recordingUrl = json['recordingUrl'];
  }
  if (json['liveDesc'] != null) {
    data.liveDesc = json['liveDesc'].toString();
  }
  if (json['cardNum'] != null) {
    data.cardNum = json['cardNum'] is String
        ? int.tryParse(json['cardNum'])
        : json['cardNum'].toInt();
  }
  if (json['amapGeo'] != null) {
    data.amapGeo = json['amapGeo'];
  }
  if (json['eventNews'] != null) {
    data.eventNews = json['eventNews'];
  }
  if (json['vr'] != null) {
    data.vr = json['vr'];
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'];
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['natureName'] != null) {
    data.natureName = json['natureName'].toString();
  }
  if (json['hiddenPhoneSrc'] != null) {
    data.hiddenPhoneSrc = json['hiddenPhoneSrc'].toString();
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? int.tryParse(json['official'])
        : json['official'].toInt();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
  }
  if (json['merchantTypeStatus'] != null) {
    data.merchantTypeStatus = json['merchantTypeStatus'] is String
        ? int.tryParse(json['merchantTypeStatus'])
        : json['merchantTypeStatus'].toInt();
  }
  if (json['channelET'] != null) {
    data.channelET = json['channelET'] is String
        ? int.tryParse(json['channelET'])
        : json['channelET'].toInt();
  }
  if (json['ultimateET'] != null) {
    data.ultimateET = json['ultimateET'] is String
        ? int.tryParse(json['ultimateET'])
        : json['ultimateET'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  return data;
}

Map<String, dynamic> orderInfoProductStoreToJson(OrderInfoProductStore entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['userId'] = entity.userId;
  data['checkInType'] = entity.checkInType;
  data['checkInFee'] = entity.checkInFee;
  data['checkInST'] = entity.checkInST;
  data['checkInET'] = entity.checkInET;
  data['channelType'] = entity.channelType;
  data['reason'] = entity.reason;
  data['reasonUrl'] = entity.reasonUrl;
  data['merchantType'] = entity.merchantType;
  data['merchantTypeAudit'] = entity.merchantTypeAudit;
  data['merchantTypeAuditTime'] = entity.merchantTypeAuditTime;
  data['promoterId'] = entity.promoterId;
  data['promoterCT'] = entity.promoterCT;
  data['merchantCity'] = entity.merchantCity?.toJson();
  data['merchantProvince'] = entity.merchantProvince;
  data['merchantArea'] = entity.merchantArea;
  data['merchantCityId'] = entity.merchantCityId;
  data['name'] = entity.name;
  data['shortName'] = entity.shortName;
  data['phone'] = entity.phone;
  data['hiddenPhone'] = entity.hiddenPhone;
  data['addr'] = entity.addr;
  data['bg'] = entity.bg;
  data['bgUrls'] = entity.bgUrls;
  data['openingTime'] = entity.openingTime;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['intro'] = entity.intro;
  data['userName'] = entity.userName;
  data['userNickname'] = entity.userNickname;
  data['userPhone'] = entity.userPhone;
  data['hot'] = entity.hot;
  data['userHeadimg'] = entity.userHeadimg;
  data['hotRankLocal'] = entity.hotRankLocal;
  data['hotRankProvince'] = entity.hotRankProvince;
  data['hotRankCountry'] = entity.hotRankCountry;
  data['tagCode'] = entity.tagCode;
  data['tagName'] = entity.tagName;
  data['tagNameBig'] = entity.tagNameBig;
  data['tagRankLocal'] = entity.tagRankLocal;
  data['tagRankProvince'] = entity.tagRankProvince;
  data['tagRankCountry'] = entity.tagRankCountry;
  data['hidden'] = entity.hidden;
  data['distance'] = entity.distance;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['lookEachOther'] = entity.lookEachOther;
  data['isFavorites'] = entity.isFavorites;
  data['favoritesUserId'] = entity.favoritesUserId;
  data['nature'] = entity.nature;
  data['incharge'] = entity.incharge;
  data['inchargePhone'] = entity.inchargePhone;
  data['headimg'] = entity.headimg;
  data['docs'] = entity.docs;
  data['albumBg'] = entity.albumBg;
  data['certified'] = entity.certified;
  data['template'] = entity.template;
  data['templates'] = entity.templates;
  data['offlinePayment'] = entity.offlinePayment;
  data['trial'] = entity.trial;
  data['trialET'] = entity.trialET;
  data['trialMerchant'] = entity.trialMerchant;
  data['trialChannel'] = entity.trialChannel;
  data['trialUltimate'] = entity.trialUltimate;
  data['trialDemotionMerchant'] = entity.trialDemotionMerchant;
  data['trialDemotionChannel'] = entity.trialDemotionChannel;
  data['isLive'] = entity.isLive;
  data['recordingUrl'] = entity.recordingUrl;
  data['liveDesc'] = entity.liveDesc;
  data['cardNum'] = entity.cardNum;
  data['amapGeo'] = entity.amapGeo;
  data['eventNews'] = entity.eventNews;
  data['vr'] = entity.vr;
  data['userCode'] = entity.userCode;
  data['statusName'] = entity.statusName;
  data['natureName'] = entity.natureName;
  data['hiddenPhoneSrc'] = entity.hiddenPhoneSrc;
  data['official'] = entity.official;
  data['ultimate'] = entity.ultimate;
  data['merchantTypeStatus'] = entity.merchantTypeStatus;
  data['channelET'] = entity.channelET;
  data['ultimateET'] = entity.ultimateET;
  data['channel'] = entity.channel;
  return data;
}

orderInfoProductStoreMerchantCityFromJson(
    OrderInfoProductStoreMerchantCity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['pcode'] != null) {
    data.pcode = json['pcode'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'].toString();
  }
  if (json['agentUserId'] != null) {
    data.agentUserId = json['agentUserId'] is String
        ? int.tryParse(json['agentUserId'])
        : json['agentUserId'].toInt();
  }
  if (json['agentUserName'] != null) {
    data.agentUserName = json['agentUserName'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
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
  if (json['tid'] != null) {
    data.tid =
        json['tid'] is String ? int.tryParse(json['tid']) : json['tid'].toInt();
  }
  if (json['orderCode'] != null) {
    data.orderCode = json['orderCode'].toString();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic> orderInfoProductStoreMerchantCityToJson(
    OrderInfoProductStoreMerchantCity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['pcode'] = entity.pcode;
  data['name'] = entity.name;
  data['cityCode'] = entity.cityCode;
  data['agentUserId'] = entity.agentUserId;
  data['agentUserName'] = entity.agentUserName;
  data['sort'] = entity.sort;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['tid'] = entity.tid;
  data['orderCode'] = entity.orderCode;
  data['pcodeStr'] = entity.pcodeStr;
  return data;
}

orderInfoProductSkusFromJson(
    OrderInfoProductSkus data, Map<String, dynamic> json) {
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
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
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
  if (json['damagePrice'] != null) {
    data.damagePrice = json['damagePrice'] is String
        ? int.tryParse(json['damagePrice'])
        : json['damagePrice'].toInt();
  }
  if (json['stock'] != null) {
    data.stock = json['stock'] is String
        ? int.tryParse(json['stock'])
        : json['stock'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['properties'] != null) {
    data.properties = json['properties'].toString();
  }
  if (json['productSpecs'] != null) {
    data.productSpecs = json['productSpecs'];
  }
  if (json['weight'] != null) {
    data.weight = json['weight'] is String
        ? int.tryParse(json['weight'])
        : json['weight'].toInt();
  }
  if (json['newsInfo'] != null) {
    data.newsInfo = json['newsInfo'];
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'];
  }
  if (json['newsId'] != null) {
    data.newsId = json['newsId'];
  }
  if (json['sharePartnerBonus'] != null) {
    data.sharePartnerBonus = json['sharePartnerBonus'] is String
        ? int.tryParse(json['sharePartnerBonus'])
        : json['sharePartnerBonus'].toInt();
  }
  if (json['causePartnerBonus'] != null) {
    data.causePartnerBonus = json['causePartnerBonus'] is String
        ? int.tryParse(json['causePartnerBonus'])
        : json['causePartnerBonus'].toInt();
  }
  if (json['retailPrice'] != null) {
    data.retailPrice = json['retailPrice'] is String
        ? int.tryParse(json['retailPrice'])
        : json['retailPrice'].toInt();
  }
  if (json['model'] != null) {
    data.model = json['model'];
  }
  if (json['unit'] != null) {
    data.unit = json['unit'];
  }
  if (json['material'] != null) {
    data.material = json['material'];
  }
  if (json['otherJson'] != null) {
    data.otherJson = json['otherJson'];
  }
  if (json['suggestedPriceYuan'] != null) {
    data.suggestedPriceYuan = json['suggestedPriceYuan'].toString();
  }
  if (json['damagePriceYuan'] != null) {
    data.damagePriceYuan = json['damagePriceYuan'].toString();
  }
  if (json['priceYuan'] != null) {
    data.priceYuan = json['priceYuan'].toString();
  }
  return data;
}

Map<String, dynamic> orderInfoProductSkusToJson(OrderInfoProductSkus entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['productCode'] = entity.productCode;
  data['name'] = entity.name;
  data['price'] = entity.price;
  data['suggestedPrice'] = entity.suggestedPrice;
  data['damagePrice'] = entity.damagePrice;
  data['stock'] = entity.stock;
  data['url'] = entity.url;
  data['properties'] = entity.properties;
  data['productSpecs'] = entity.productSpecs;
  data['weight'] = entity.weight;
  data['newsInfo'] = entity.newsInfo;
  data['storeCode'] = entity.storeCode;
  data['newsId'] = entity.newsId;
  data['sharePartnerBonus'] = entity.sharePartnerBonus;
  data['causePartnerBonus'] = entity.causePartnerBonus;
  data['retailPrice'] = entity.retailPrice;
  data['model'] = entity.model;
  data['unit'] = entity.unit;
  data['material'] = entity.material;
  data['otherJson'] = entity.otherJson;
  data['suggestedPriceYuan'] = entity.suggestedPriceYuan;
  data['damagePriceYuan'] = entity.damagePriceYuan;
  data['priceYuan'] = entity.priceYuan;
  return data;
}

orderInfoProductFileJsonObjFromJson(
    OrderInfoProductFileJsonObj data, Map<String, dynamic> json) {
  if (json['illustration'] != null) {
    data.illustration = (json['illustration'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  if (json['longPicture'] != null) {
    data.longPicture = (json['longPicture'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  return data;
}

Map<String, dynamic> orderInfoProductFileJsonObjToJson(
    OrderInfoProductFileJsonObj entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['illustration'] = entity.illustration;
  data['longPicture'] = entity.longPicture;
  return data;
}
