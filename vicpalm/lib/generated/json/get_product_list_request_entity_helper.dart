import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_request_entity.dart';

getProductListRequestEntityFromJson(
    GetProductListRequestEntity data, Map<String, dynamic> json) {
  if (json['pageIndex'] != null) {
    data.pageIndex = json['pageIndex'] is String
        ? int.tryParse(json['pageIndex'])
        : json['pageIndex'].toInt();
  }
  if (json['pageLimit'] != null) {
    data.pageLimit = json['pageLimit'] is String
        ? int.tryParse(json['pageLimit'])
        : json['pageLimit'].toInt();
  }
  if (json['productTypeCode'] != null) {
    data.productTypeCode = json['productTypeCode'].toString();
  }
  if (json['addressType'] != null) {
    data.addressType = json['addressType'].toString();
  }
  if (json['sortType'] != null) {
    data.sortType = json['sortType'].toString();
  }
  if (json['sortOrder'] != null) {
    data.sortOrder = json['sortOrder'].toString();
  }
  if (json['tagCodes'] != null) {
    data.tagCodes = json['tagCodes'].toString();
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
  if (json['typeCodes'] != null) {
    data.typeCodes = json['typeCodes'].toString();
  }
  if (json['excludedProductTypeCodes'] != null) {
    data.excludedProductTypeCodes = json['excludedProductTypeCodes'].toString();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['locationCityId'] != null) {
    data.locationCityId = json['locationCityId'] is String
        ? int.tryParse(json['locationCityId'])
        : json['locationCityId'].toInt();
  }
  return data;
}

Map<String, dynamic> getProductListRequestEntityToJson(
    GetProductListRequestEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['pageIndex'] = entity.pageIndex;
  data['pageLimit'] = entity.pageLimit;
  data['productTypeCode'] = entity.productTypeCode;
  data['addressType'] = entity.addressType;
  data['sortType'] = entity.sortType;
  data['sortOrder'] = entity.sortOrder;
  data['tagCodes'] = entity.tagCodes;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['typeCodes'] = entity.typeCodes;
  data['excludedProductTypeCodes'] = entity.excludedProductTypeCodes;
  data['hidden'] = entity.hidden;
  data['locationCityId'] = entity.locationCityId;
  return data;
}
