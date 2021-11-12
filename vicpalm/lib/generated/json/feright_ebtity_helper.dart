import 'package:com_weclubbing_vicpalm/routes/user/models/freight/feright_ebtity.dart';

ferightEntityFromJson(FerightEntity data, Map<String, dynamic> json) {
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => FerightEbtityList().fromJson(v))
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
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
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
  return data;
}

Map<String, dynamic> ferightEntityToJson(FerightEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['condition'] = entity.condition;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpEnable'] = entity.jumpEnable;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  return data;
}

ferightEbtityListFromJson(FerightEbtityList data, Map<String, dynamic> json) {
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
  if (json['chargeType'] != null) {
    data.chargeType = json['chargeType'] is String
        ? int.tryParse(json['chargeType'])
        : json['chargeType'].toInt();
  }
  if (json['freeShippAreaList'] != null) {
    data.freeShippAreaList = (json['freeShippAreaList'] as List)
        .map((v) => FerightEbtityListFreeShippAreaList().fromJson(v))
        .toList();
  }
  if (json['payAreaList'] != null) {
    data.payAreaList = (json['payAreaList'] as List)
        .map((v) => FerightEbtityListNotlogisticAreaList().fromJson(v))
        .toList();
  }
  if (json['notlogisticAreaList'] != null) {
    data.notlogisticAreaList = (json['notlogisticAreaList'] as List)
        .map((v) => FerightEbtityListNotlogisticAreaList().fromJson(v))
        .toList();
  }
  if (json['chargerDetailList'] != null) {
    data.chargerDetailList = (json['chargerDetailList'] as List)
        .map((v) => FerightEbtityListNotlogisticAreaList().fromJson(v))
        .toList();
  }
  if (json['isAllFreeShipp'] != null) {
    data.isAllFreeShipp = json['isAllFreeShipp'] is String
        ? int.tryParse(json['isAllFreeShipp'])
        : json['isAllFreeShipp'].toInt();
  }
  return data;
}

Map<String, dynamic> ferightEbtityListToJson(FerightEbtityList entity) {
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
  data['chargeType'] = entity.chargeType;
  data['freeShippAreaList'] =
      entity.freeShippAreaList?.map((v) => v.toJson())?.toList();
  data['payAreaList'] = entity.payAreaList?.map((v) => v.toJson())?.toList();
  data['notlogisticAreaList'] =
      entity.notlogisticAreaList?.map((v) => v.toJson())?.toList();
  data['chargerDetailList'] =
      entity.chargerDetailList?.map((v) => v.toJson())?.toList();
  data['isAllFreeShipp'] = entity.isAllFreeShipp;
  return data;
}

ferightEbtityListFreeShippAreaListFromJson(
    FerightEbtityListFreeShippAreaList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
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
  if (json['isDelete'] != null) {
    data.isDelete = json['isDelete'] is String
        ? int.tryParse(json['isDelete'])
        : json['isDelete'].toInt();
  }
  if (json['isHaveLogisticArea'] != null) {
    data.isHaveLogisticArea = json['isHaveLogisticArea'] is String
        ? int.tryParse(json['isHaveLogisticArea'])
        : json['isHaveLogisticArea'].toInt();
  }
  return data;
}

Map<String, dynamic> ferightEbtityListFreeShippAreaListToJson(
    FerightEbtityListFreeShippAreaList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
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
  data['isDelete'] = entity.isDelete;
  data['isHaveLogisticArea'] = entity.isHaveLogisticArea;
  return data;
}

ferightEbtityListNotlogisticAreaListFromJson(
    FerightEbtityListNotlogisticAreaList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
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
    data.basicPrice = json['basicPrice'] is String
        ? int.tryParse(json['basicPrice'])
        : json['basicPrice'].toInt();
  }
  if (json['increaseNum'] != null) {
    data.increaseNum = json['increaseNum'] is String
        ? int.tryParse(json['increaseNum'])
        : json['increaseNum'].toInt();
  }
  if (json['increasePrice'] != null) {
    data.increasePrice = json['increasePrice'] is String
        ? int.tryParse(json['increasePrice'])
        : json['increasePrice'].toInt();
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
  if (json['isDelete'] != null) {
    data.isDelete = json['isDelete'] is String
        ? int.tryParse(json['isDelete'])
        : json['isDelete'].toInt();
  }
  if (json['isHaveLogisticArea'] != null) {
    data.isHaveLogisticArea = json['isHaveLogisticArea'] is String
        ? int.tryParse(json['isHaveLogisticArea'])
        : json['isHaveLogisticArea'].toInt();
  }
  return data;
}

Map<String, dynamic> ferightEbtityListNotlogisticAreaListToJson(
    FerightEbtityListNotlogisticAreaList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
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
  data['isDelete'] = entity.isDelete;
  data['isHaveLogisticArea'] = entity.isHaveLogisticArea;
  return data;
}
