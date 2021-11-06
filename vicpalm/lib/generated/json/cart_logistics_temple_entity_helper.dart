import 'package:com_weclubbing_vicpalm/routes/order/models/cart_logistics_temple_entity.dart';

cartLogisticsTempleEntityFromJson(
    CartLogisticsTempleEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'].toString();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['logistictempCode'] != null) {
    data.logistictempCode = json['logistictempCode'].toString();
  }
  if (json['provinceCode'] != null) {
    data.provinceCode = json['provinceCode'].toString();
  }
  if (json['provinceName'] != null) {
    data.provinceName = json['provinceName'].toString();
  }
  if (json['proBasicNum'] != null) {
    data.proBasicNum = json['proBasicNum'] is String
        ? int.tryParse(json['proBasicNum'])
        : json['proBasicNum'].toInt();
  }
  if (json['basicPrice'] != null) {
    data.basicPrice = json['basicPrice'].toString();
  }
  if (json['increaseNum'] != null) {
    data.increaseNum = json['increaseNum'] is String
        ? int.tryParse(json['increaseNum'])
        : json['increaseNum'].toInt();
  }
  if (json['increasePrice'] != null) {
    data.increasePrice = json['increasePrice'].toString();
  }
  if (json['areaType'] != null) {
    data.areaType = json['areaType'] is String
        ? int.tryParse(json['areaType'])
        : json['areaType'].toInt();
  }
  if (json['isArrival'] != null) {
    data.isArrival = json['isArrival'] is String
        ? int.tryParse(json['isArrival'])
        : json['isArrival'].toInt();
  }
  if (json['freePostageNum'] != null) {
    data.freePostageNum = json['freePostageNum'] is String
        ? int.tryParse(json['freePostageNum'])
        : json['freePostageNum'].toInt();
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'].toString();
  }
  if (json['modifiedUserId'] != null) {
    data.modifiedUserId = json['modifiedUserId'].toString();
  }
  if (json['isDelete'] != null) {
    data.isDelete = json['isDelete'] is String
        ? int.tryParse(json['isDelete'])
        : json['isDelete'].toInt();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['logisticsTemple'] != null) {
    data.logisticsTemple =
        CartLogisticsTempleLogisticsTemple().fromJson(json['logisticsTemple']);
  }
  if (json['isHaveLogisticArea'] != null) {
    data.isHaveLogisticArea = json['isHaveLogisticArea'] is String
        ? int.tryParse(json['isHaveLogisticArea'])
        : json['isHaveLogisticArea'].toInt();
  }
  if (json['delivery'] != null) {
    data.delivery = json['delivery'];
  }
  if (json['deliveryPrice'] != null) {
    data.deliveryPrice = json['deliveryPrice'] is String
        ? double.tryParse(json['deliveryPrice'])
        : json['deliveryPrice'].toDouble();
  }
  return data;
}

Map<String, dynamic> cartLogisticsTempleEntityToJson(
    CartLogisticsTempleEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['logistictempCode'] = entity.logistictempCode;
  data['provinceCode'] = entity.provinceCode;
  data['provinceName'] = entity.provinceName;
  data['proBasicNum'] = entity.proBasicNum;
  data['basicPrice'] = entity.basicPrice;
  data['increaseNum'] = entity.increaseNum;
  data['increasePrice'] = entity.increasePrice;
  data['areaType'] = entity.areaType;
  data['isArrival'] = entity.isArrival;
  data['freePostageNum'] = entity.freePostageNum;
  data['createdUserId'] = entity.createdUserId;
  data['modifiedUserId'] = entity.modifiedUserId;
  data['isDelete'] = entity.isDelete;
  data['productCode'] = entity.productCode;
  data['logisticsTemple'] = entity.logisticsTemple?.toJson();
  data['isHaveLogisticArea'] = entity.isHaveLogisticArea;
  data['delivery'] = entity.delivery;
  data['deliveryPrice'] = entity.deliveryPrice;
  return data;
}

cartLogisticsTempleLogisticsTempleFromJson(
    CartLogisticsTempleLogisticsTemple data, Map<String, dynamic> json) {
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
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['storeCode'] != null) {
    data.storeCode = json['storeCode'].toString();
  }
  if (json['sourceAddress'] != null) {
    data.sourceAddress = json['sourceAddress'].toString();
  }
  if (json['sourceProvinceCode'] != null) {
    data.sourceProvinceCode = json['sourceProvinceCode'].toString();
  }
  if (json['sourceCityCode'] != null) {
    data.sourceCityCode = json['sourceCityCode'].toString();
  }
  if (json['sourceAreaCode'] != null) {
    data.sourceAreaCode = json['sourceAreaCode'].toString();
  }
  if (json['sourceProvinceName'] != null) {
    data.sourceProvinceName = json['sourceProvinceName'].toString();
  }
  if (json['sourceCityName'] != null) {
    data.sourceCityName = json['sourceCityName'].toString();
  }
  if (json['sourceAreaName'] != null) {
    data.sourceAreaName = json['sourceAreaName'].toString();
  }
  if (json['sourceAllAddress'] != null) {
    data.sourceAllAddress = json['sourceAllAddress'].toString();
  }
  if (json['createdUserId'] != null) {
    data.createdUserId = json['createdUserId'].toString();
  }
  if (json['createdUserName'] != null) {
    data.createdUserName = json['createdUserName'].toString();
  }
  if (json['modifiedUserId'] != null) {
    data.modifiedUserId = json['modifiedUserId'].toString();
  }
  if (json['modifiedUserName'] != null) {
    data.modifiedUserName = json['modifiedUserName'].toString();
  }
  if (json['productCode'] != null) {
    data.productCode = json['productCode'].toString();
  }
  if (json['chargeType'] != null) {
    data.chargeType = json['chargeType'] is String
        ? int.tryParse(json['chargeType'])
        : json['chargeType'].toInt();
  }
  if (json['freeShippAreaList'] != null) {
    data.freeShippAreaList = (json['freeShippAreaList'] as List)
        .map((v) => v)
        .toList()
        .cast<dynamic>();
  }
  if (json['payAreaList'] != null) {
    data.payAreaList =
        (json['payAreaList'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['notlogisticAreaList'] != null) {
    data.notlogisticAreaList = (json['notlogisticAreaList'] as List)
        .map((v) => v)
        .toList()
        .cast<dynamic>();
  }
  if (json['chargerDetailList'] != null) {
    data.chargerDetailList = (json['chargerDetailList'] as List)
        .map((v) => v)
        .toList()
        .cast<dynamic>();
  }
  if (json['isAllFreeShipp'] != null) {
    data.isAllFreeShipp = json['isAllFreeShipp'] is String
        ? int.tryParse(json['isAllFreeShipp'])
        : json['isAllFreeShipp'].toInt();
  }
  return data;
}

Map<String, dynamic> cartLogisticsTempleLogisticsTempleToJson(
    CartLogisticsTempleLogisticsTemple entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['storeCode'] = entity.storeCode;
  data['sourceAddress'] = entity.sourceAddress;
  data['sourceProvinceCode'] = entity.sourceProvinceCode;
  data['sourceCityCode'] = entity.sourceCityCode;
  data['sourceAreaCode'] = entity.sourceAreaCode;
  data['sourceProvinceName'] = entity.sourceProvinceName;
  data['sourceCityName'] = entity.sourceCityName;
  data['sourceAreaName'] = entity.sourceAreaName;
  data['sourceAllAddress'] = entity.sourceAllAddress;
  data['createdUserId'] = entity.createdUserId;
  data['createdUserName'] = entity.createdUserName;
  data['modifiedUserId'] = entity.modifiedUserId;
  data['modifiedUserName'] = entity.modifiedUserName;
  data['productCode'] = entity.productCode;
  data['chargeType'] = entity.chargeType;
  data['freeShippAreaList'] = entity.freeShippAreaList;
  data['payAreaList'] = entity.payAreaList;
  data['notlogisticAreaList'] = entity.notlogisticAreaList;
  data['chargerDetailList'] = entity.chargerDetailList;
  data['isAllFreeShipp'] = entity.isAllFreeShipp;
  return data;
}
