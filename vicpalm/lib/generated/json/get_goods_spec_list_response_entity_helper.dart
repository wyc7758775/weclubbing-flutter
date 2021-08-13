import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_spec_list_response_entity.dart';

getGoodsSpecListResponseDataFromJson(
    GetGoodsSpecListResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['valueType'] != null) {
    data.valueType = json['valueType'].toString();
  }
  if (json['productSpecs'] != null) {
    data.productSpecs = (json['productSpecs'] as List)
        .map((v) => GetGoodsSpecListResponseDataProductSpecs().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> getGoodsSpecListResponseDataToJson(
    GetGoodsSpecListResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['status'] = entity.status;
  data['name'] = entity.name;
  data['valueType'] = entity.valueType;
  data['productSpecs'] = entity.productSpecs?.map((v) => v.toJson())?.toList();
  return data;
}

getGoodsSpecListResponseDataProductSpecsFromJson(
    GetGoodsSpecListResponseDataProductSpecs data, Map<String, dynamic> json) {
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
  if (json['specCode'] != null) {
    data.specCode = json['specCode'].toString();
  }
  if (json['value'] != null) {
    data.value = json['value'].toString();
  }
  return data;
}

Map<String, dynamic> getGoodsSpecListResponseDataProductSpecsToJson(
    GetGoodsSpecListResponseDataProductSpecs entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['productCode'] = entity.productCode;
  data['specCode'] = entity.specCode;
  data['value'] = entity.value;
  return data;
}
