import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';

customerAddressFromJson(CustomerAddress data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['provinceName'] != null) {
    data.provinceName = json['provinceName'].toString();
  }
  if (json['provinceCode'] != null) {
    data.provinceCode = json['provinceCode'].toString();
  }
  if (json['cityName'] != null) {
    data.cityName = json['cityName'].toString();
  }
  if (json['cityCode'] != null) {
    data.cityCode = json['cityCode'].toString();
  }
  if (json['areaName'] != null) {
    data.areaName = json['areaName'].toString();
  }
  if (json['areaCode'] != null) {
    data.areaCode = json['areaCode'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['linkman'] != null) {
    data.linkman = json['linkman'].toString();
  }
  if (json['isDefault'] != null) {
    data.isDefault = json['isDefault'] is String
        ? int.tryParse(json['isDefault'])
        : json['isDefault'].toInt();
  }
  if (json['isDefaultEnum'] != null) {
    data.isDefaultEnum = json['isDefaultEnum'].toString();
  }
  return data;
}

Map<String, dynamic> customerAddressToJson(CustomerAddress entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['status'] = entity.status;
  data['userCode'] = entity.userCode;
  data['address'] = entity.address;
  data['provinceName'] = entity.provinceName;
  data['provinceCode'] = entity.provinceCode;
  data['cityName'] = entity.cityName;
  data['cityCode'] = entity.cityCode;
  data['areaName'] = entity.areaName;
  data['areaCode'] = entity.areaCode;
  data['phone'] = entity.phone;
  data['linkman'] = entity.linkman;
  data['isDefault'] = entity.isDefault;
  data['isDefaultEnum'] = entity.isDefaultEnum;
  return data;
}
