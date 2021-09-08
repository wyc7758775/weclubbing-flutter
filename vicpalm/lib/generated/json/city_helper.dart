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
  if (json['isArrival'] != null) {
    data.isArrival = json['isArrival'] is String
        ? int.tryParse(json['isArrival'])
        : json['isArrival'].toInt();
  }
  if (json['proBasicNum'] != null) {
    data.proBasicNum = json['proBasicNum'] is String
        ? double.tryParse(json['proBasicNum'])
        : json['proBasicNum'].toDouble();
  }
  if (json['basicPrice'] != null) {
    data.basicPrice = json['basicPrice'] is String
        ? double.tryParse(json['basicPrice'])
        : json['basicPrice'].toDouble();
  }
  if (json['increaseNum'] != null) {
    data.increaseNum = json['increaseNum'] is String
        ? double.tryParse(json['increaseNum'])
        : json['increaseNum'].toDouble();
  }
  if (json['increasePrice'] != null) {
    data.increasePrice = json['increasePrice'] is String
        ? double.tryParse(json['increasePrice'])
        : json['increasePrice'].toDouble();
  }
  if (json['freePostageNum'] != null) {
    data.freePostageNum = json['freePostageNum'].toString();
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
  data['isArrival'] = entity.isArrival;
  data['proBasicNum'] = entity.proBasicNum;
  data['basicPrice'] = entity.basicPrice;
  data['increaseNum'] = entity.increaseNum;
  data['increasePrice'] = entity.increasePrice;
  data['freePostageNum'] = entity.freePostageNum;
  return data;
}
