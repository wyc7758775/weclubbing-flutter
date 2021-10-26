import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_coupons_entity.dart';

goodsCouponsEntityFromJson(GoodsCouponsEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? double.tryParse(json['createdTime'])
        : json['createdTime'].toDouble();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? double.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toDouble();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? double.tryParse(json['status'])
        : json['status'].toDouble();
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
    data.customerOrderCode = json['customerOrderCode'];
  }
  if (json['isVisible'] != null) {
    data.isVisible = json['isVisible'] is String
        ? double.tryParse(json['isVisible'])
        : json['isVisible'].toDouble();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'].toString();
  }
  if (json['startTime'] != null) {
    data.startTime = json['startTime'] is String
        ? double.tryParse(json['startTime'])
        : json['startTime'].toDouble();
  }
  if (json['endTime'] != null) {
    data.endTime = json['endTime'] is String
        ? double.tryParse(json['endTime'])
        : json['endTime'].toDouble();
  }
  if (json['value'] != null) {
    data.value = json['value'] is String
        ? double.tryParse(json['value'])
        : json['value'].toDouble();
  }
  if (json['operation'] != null) {
    data.operation = json['operation'].toString();
  }
  if (json['minPrice'] != null) {
    data.minPrice = json['minPrice'] is String
        ? double.tryParse(json['minPrice'])
        : json['minPrice'].toDouble();
  }
  if (json['typeCount'] != null) {
    data.typeCount = json['typeCount'] is String
        ? double.tryParse(json['typeCount'])
        : json['typeCount'].toDouble();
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
  if (json['valueYuan'] != null) {
    data.valueYuan = json['valueYuan'] is String
        ? double.tryParse(json['valueYuan'])
        : json['valueYuan'].toDouble();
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
  if (json['statusStr'] != null) {
    data.statusStr = json['statusStr'].toString();
  }
  return data;
}

Map<String, dynamic> goodsCouponsEntityToJson(GoodsCouponsEntity entity) {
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
  data['valueYuan'] = entity.valueYuan;
  data['typeCodeName'] = entity.typeCodeName;
  data['typeCodeEnum'] = entity.typeCodeEnum;
  data['operationEnum'] = entity.operationEnum;
  data['statusStr'] = entity.statusStr;
  return data;
}
