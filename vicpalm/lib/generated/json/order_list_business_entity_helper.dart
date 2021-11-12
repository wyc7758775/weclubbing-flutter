import 'package:com_weclubbing_vicpalm/routes/order/models/order_list_business_entity.dart';

orderListBusinessEntityFromJson(
    OrderListBusinessEntity data, Map<String, dynamic> json) {
  if (json['orderKey'] != null) {
    data.orderKey = json['orderKey'];
  }
  if (json['orderSort'] != null) {
    data.orderSort = json['orderSort'];
  }
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['filterKey'] != null) {
    data.filterKey = json['filterKey'];
  }
  if (json['filter'] != null) {
    data.filter = json['filter'];
  }
  if (json['extend'] != null) {
    data.extend = json['extend'];
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => OrderListBusinessList().fromJson(v))
        .toList();
  }
  if (json['index'] != null) {
    data.index = json['index'] is String
        ? int.tryParse(json['index'])
        : json['index'].toInt();
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  if (json['page'] != null) {
    data.page = json['page'] is String
        ? int.tryParse(json['page'])
        : json['page'].toInt();
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'];
  }
  return data;
}

Map<String, dynamic> orderListBusinessEntityToJson(
    OrderListBusinessEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderKey'] = entity.orderKey;
  data['orderSort'] = entity.orderSort;
  data['condition'] = entity.condition;
  data['filterKey'] = entity.filterKey;
  data['filter'] = entity.filter;
  data['extend'] = entity.extend;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpEnable'] = entity.jumpEnable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['jumpDisable'] = entity.jumpDisable;
  data['searchValue'] = entity.searchValue;
  return data;
}

orderListBusinessListFromJson(
    OrderListBusinessList data, Map<String, dynamic> json) {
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
    data.store = OrderListBusinessListStore().fromJson(json['store']);
  }
  if (json['onshelfStore'] != null) {
    data.onshelfStore =
        OrderListBusinessListOnshelfStore().fromJson(json['onshelfStore']);
  }
  if (json['user'] != null) {
    data.user = OrderListBusinessListUser().fromJson(json['user']);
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
    data.lng =
        json['lng'] is String ? int.tryParse(json['lng']) : json['lng'].toInt();
  }
  if (json['lat'] != null) {
    data.lat =
        json['lat'] is String ? int.tryParse(json['lat']) : json['lat'].toInt();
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
    data.carriageBatchCode = json['carriageBatchCode'].toString();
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
    data.payMode = json['payMode'];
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
        .map((v) => OrderListBusinessListVariables().fromJson(v))
        .toList();
  }
  if (json['items'] != null) {
    data.items = (json['items'] as List)
        .map((v) => OrderListBusinessListItems().fromJson(v))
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
    data.startTime = json['startTime'];
  }
  if (json['eventAddress'] != null) {
    data.eventAddress = json['eventAddress'];
  }
  if (json['eventLng'] != null) {
    data.eventLng = json['eventLng'] is String
        ? int.tryParse(json['eventLng'])
        : json['eventLng'].toInt();
  }
  if (json['eventLat'] != null) {
    data.eventLat = json['eventLat'] is String
        ? int.tryParse(json['eventLat'])
        : json['eventLat'].toInt();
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
    data.productCode = json['productCode'];
  }
  if (json['product'] != null) {
    data.product = json['product'];
  }
  if (json['activityInfo'] != null) {
    data.activityInfo =
        OrderListBusinessListActivityInfo().fromJson(json['activityInfo']);
  }
  if (json['isSignedEnum'] != null) {
    data.isSignedEnum = json['isSignedEnum'].toString();
  }
  return data;
}

Map<String, dynamic> orderListBusinessListToJson(OrderListBusinessList entity) {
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
  data['product'] = entity.product;
  data['activityInfo'] = entity.activityInfo?.toJson();
  data['isSignedEnum'] = entity.isSignedEnum;
  return data;
}

orderListBusinessListStoreFromJson(
    OrderListBusinessListStore data, Map<String, dynamic> json) {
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

Map<String, dynamic> orderListBusinessListStoreToJson(
    OrderListBusinessListStore entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['bgUrls'] = entity.bgUrls;
  data['storePhone'] = entity.storePhone;
  data['name'] = entity.name;
  data['id'] = entity.id;
  data['userId'] = entity.userId;
  return data;
}

orderListBusinessListOnshelfStoreFromJson(
    OrderListBusinessListOnshelfStore data, Map<String, dynamic> json) {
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

Map<String, dynamic> orderListBusinessListOnshelfStoreToJson(
    OrderListBusinessListOnshelfStore entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['headimg'] = entity.headimg;
  data['phone'] = entity.phone;
  data['bgUrls'] = entity.bgUrls;
  data['name'] = entity.name;
  data['id'] = entity.id;
  data['userId'] = entity.userId;
  return data;
}

orderListBusinessListUserFromJson(
    OrderListBusinessListUser data, Map<String, dynamic> json) {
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

Map<String, dynamic> orderListBusinessListUserToJson(
    OrderListBusinessListUser entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['headimg'] = entity.headimg;
  data['phone'] = entity.phone;
  data['nickname'] = entity.nickname;
  data['id'] = entity.id;
  return data;
}

orderListBusinessListVariablesFromJson(
    OrderListBusinessListVariables data, Map<String, dynamic> json) {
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

Map<String, dynamic> orderListBusinessListVariablesToJson(
    OrderListBusinessListVariables entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['orderCode'] = entity.orderCode;
  data['keyName'] = entity.keyName;
  data['value'] = entity.value;
  data['keyNameEnum'] = entity.keyNameEnum;
  data['keyNameName'] = entity.keyNameName;
  return data;
}

orderListBusinessListItemsFromJson(
    OrderListBusinessListItems data, Map<String, dynamic> json) {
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
    data.afterSale = json['afterSale'];
  }
  if (json['coupons'] != null) {
    data.coupons = (json['coupons'] as List)
        .map((v) => OrderListBusinessListItemsCoupons().fromJson(v))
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
    data.orderAfter =
        OrderListBusinessListItemsOrderAfter().fromJson(json['orderAfter']);
  }
  if (json['logisticsInfo'] != null) {
    data.logisticsInfo = OrderListBusinessListItemsLogisticsInfo()
        .fromJson(json['logisticsInfo']);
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

Map<String, dynamic> orderListBusinessListItemsToJson(
    OrderListBusinessListItems entity) {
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
  data['afterSale'] = entity.afterSale;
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

orderListBusinessListItemsCouponsFromJson(
    OrderListBusinessListItemsCoupons data, Map<String, dynamic> json) {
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
    data.batchCode = json['batchCode'].toString();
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
        ? double.tryParse(json['valueYuan'])
        : json['valueYuan'].toDouble();
  }
  if (json['statusStr'] != null) {
    data.statusStr = json['statusStr'].toString();
  }
  return data;
}

Map<String, dynamic> orderListBusinessListItemsCouponsToJson(
    OrderListBusinessListItemsCoupons entity) {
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

orderListBusinessListItemsOrderAfterFromJson(
    OrderListBusinessListItemsOrderAfter data, Map<String, dynamic> json) {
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

Map<String, dynamic> orderListBusinessListItemsOrderAfterToJson(
    OrderListBusinessListItemsOrderAfter entity) {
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

orderListBusinessListItemsLogisticsInfoFromJson(
    OrderListBusinessListItemsLogisticsInfo data, Map<String, dynamic> json) {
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

Map<String, dynamic> orderListBusinessListItemsLogisticsInfoToJson(
    OrderListBusinessListItemsLogisticsInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['isArrival'] = entity.isArrival;
  data['carriagePrice'] = entity.carriagePrice;
  data['tag'] = entity.tag;
  data['type'] = entity.type;
  data['tips'] = entity.tips;
  return data;
}

orderListBusinessListActivityInfoFromJson(
    OrderListBusinessListActivityInfo data, Map<String, dynamic> json) {
  if (json['activityCode'] != null) {
    data.activityCode = json['activityCode'].toString();
  }
  if (json['activityType'] != null) {
    data.activityType = json['activityType'].toString();
  }
  if (json['teamCode'] != null) {
    data.teamCode = json['teamCode'].toString();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['groupNum'] != null) {
    data.groupNum = json['groupNum'].toString();
  }
  if (json['endTime'] != null) {
    data.endTime = json['endTime'] is String
        ? int.tryParse(json['endTime'])
        : json['endTime'].toInt();
  }
  if (json['members'] != null) {
    data.members = json['members'];
  }
  if (json['teamNum'] != null) {
    data.teamNum = json['teamNum'];
  }
  return data;
}

Map<String, dynamic> orderListBusinessListActivityInfoToJson(
    OrderListBusinessListActivityInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['activityCode'] = entity.activityCode;
  data['activityType'] = entity.activityType;
  data['teamCode'] = entity.teamCode;
  data['time'] = entity.time;
  data['groupNum'] = entity.groupNum;
  data['endTime'] = entity.endTime;
  data['members'] = entity.members;
  data['teamNum'] = entity.teamNum;
  return data;
}
