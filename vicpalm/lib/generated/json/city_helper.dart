import 'package:com_weclubbing_vicpalm/routes/address/models/city.dart';

cityFromJson(City data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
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
        ? double.tryParse(json['sort'])
        : json['sort'].toDouble();
  }
  if (json['txCode'] != null) {
    data.txCode = json['txCode'].toString();
  }
  if (json['pcodeStr'] != null) {
    data.pcodeStr = json['pcodeStr'].toString();
  }
  if (json['isSelect'] != null) {
    data.isSelect = json['isSelect'];
  }
  return data;
}

Map<String, dynamic> cityToJson(City entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['cityCode'] = entity.cityCode;
  data['lng'] = entity.lng;
  data['lat'] = entity.lat;
  data['sort'] = entity.sort;
  data['txCode'] = entity.txCode;
  data['pcodeStr'] = entity.pcodeStr;
  data['isSelect'] = entity.isSelect;
  return data;
}
