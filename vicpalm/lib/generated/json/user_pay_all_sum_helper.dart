import 'package:com_weclubbing_vicpalm/routes/user/models/profit/user_pay_all_sum.dart';

userPayAllSumFromJson(UserPayAllSum data, Map<String, dynamic> json) {
  if (json['totalAmount'] != null) {
    data.totalAmount = json['totalAmount'] is String
        ? int.tryParse(json['totalAmount'])
        : json['totalAmount'].toInt();
  }
  if (json['serviceAmount'] != null) {
    data.serviceAmount = json['serviceAmount'] is String
        ? int.tryParse(json['serviceAmount'])
        : json['serviceAmount'].toInt();
  }
  if (json['taxAmount'] != null) {
    data.taxAmount = json['taxAmount'] is String
        ? int.tryParse(json['taxAmount'])
        : json['taxAmount'].toInt();
  }
  if (json['idCardOk'] != null) {
    data.idCardOk = json['idCardOk'];
  }
  if (json['licenseOk'] != null) {
    data.licenseOk = json['licenseOk'];
  }
  if (json['packageAmount'] != null) {
    data.packageAmount = json['packageAmount'] is String
        ? int.tryParse(json['packageAmount'])
        : json['packageAmount'].toInt();
  }
  return data;
}

Map<String, dynamic> userPayAllSumToJson(UserPayAllSum entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['totalAmount'] = entity.totalAmount;
  data['serviceAmount'] = entity.serviceAmount;
  data['taxAmount'] = entity.taxAmount;
  data['idCardOk'] = entity.idCardOk;
  data['licenseOk'] = entity.licenseOk;
  data['packageAmount'] = entity.packageAmount;
  return data;
}
