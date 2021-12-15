import 'package:com_weclubbing_vicpalm/routes/address/models/city_classification_response_entity.dart';

provinceClassifyDataFromJson(
    ProvinceClassifyData data, Map<String, dynamic> json) {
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
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['txCode'] != null) {
    data.txCode = json['txCode'].toString();
  }
  if (json['children'] != null) {
    data.children = (json['children'] as List)
        .map((v) => CityClassifyData().fromJson(v))
        .toList();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic> provinceClassifyDataToJson(ProvinceClassifyData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['pcode'] = entity.pcode;
  data['name'] = entity.name;
  data['cityCode'] = entity.cityCode;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['sort'] = entity.sort;
  data['txCode'] = entity.txCode;
  data['children'] = entity.children?.map((v) => v.toJson())?.toList();
  data['pcodeStr'] = entity.pcodeStr;
  return data;
}

cityClassifyDataFromJson(CityClassifyData data, Map<String, dynamic> json) {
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
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['txCode'] != null) {
    data.txCode = json['txCode'].toString();
  }
  if (json['children'] != null) {
    data.children = (json['children'] as List)
        .map((v) => CountyOrAreaClassifyData().fromJson(v))
        .toList();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic> cityClassifyDataToJson(CityClassifyData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['pcode'] = entity.pcode;
  data['name'] = entity.name;
  data['cityCode'] = entity.cityCode;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['sort'] = entity.sort;
  data['txCode'] = entity.txCode;
  data['children'] = entity.children?.map((v) => v.toJson())?.toList();
  data['pcodeStr'] = entity.pcodeStr;
  return data;
}

countyOrAreaClassifyDataFromJson(
    CountyOrAreaClassifyData data, Map<String, dynamic> json) {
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
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['txCode'] != null) {
    data.txCode = json['txCode'].toString();
  }
  if (json['children'] != null) {
    data.children = json['children'];
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  return data;
}

Map<String, dynamic> countyOrAreaClassifyDataToJson(
    CountyOrAreaClassifyData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['pcode'] = entity.pcode;
  data['name'] = entity.name;
  data['cityCode'] = entity.cityCode;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['sort'] = entity.sort;
  data['txCode'] = entity.txCode;
  data['children'] = entity.children;
  data['pcodeStr'] = entity.pcodeStr;
  return data;
}
