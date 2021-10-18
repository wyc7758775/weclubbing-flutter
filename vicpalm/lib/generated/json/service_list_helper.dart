import 'package:com_weclubbing_vicpalm/routes/merchant/models/service_list.dart';

serviceListFromJson(ServiceList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? double.tryParse(json['status'])
        : json['status'].toDouble();
  }
  if (json['accountType'] != null) {
    data.accountType = json['accountType'].toString();
  }
  if (json['account'] != null) {
    data.account = json['account'].toString();
  }
  if (json['serviceCode'] != null) {
    data.serviceCode = json['serviceCode'].toString();
  }
  if (json['serviceName'] != null) {
    data.serviceName = json['serviceName'].toString();
  }
  if (json['timeST'] != null) {
    data.timeST = json['timeST'] is String
        ? double.tryParse(json['timeST'])
        : json['timeST'].toDouble();
  }
  if (json['timeET'] != null) {
    data.timeET = json['timeET'] is String
        ? double.tryParse(json['timeET'])
        : json['timeET'].toDouble();
  }
  if (json['timeCheck'] != null) {
    data.timeCheck = json['timeCheck'] is String
        ? double.tryParse(json['timeCheck'])
        : json['timeCheck'].toDouble();
  }
  if (json['timeUnit'] != null) {
    data.timeUnit = json['timeUnit'].toString();
  }
  if (json['timeSum'] != null) {
    data.timeSum = json['timeSum'] is String
        ? double.tryParse(json['timeSum'])
        : json['timeSum'].toDouble();
  }
  if (json['timeUsed'] != null) {
    data.timeUsed = json['timeUsed'] is String
        ? double.tryParse(json['timeUsed'])
        : json['timeUsed'].toDouble();
  }
  if (json['timeRest'] != null) {
    data.timeRest = json['timeRest'] is String
        ? double.tryParse(json['timeRest'])
        : json['timeRest'].toDouble();
  }
  return data;
}

Map<String, dynamic> serviceListToJson(ServiceList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['status'] = entity.status;
  data['accountType'] = entity.accountType;
  data['account'] = entity.account;
  data['serviceCode'] = entity.serviceCode;
  data['serviceName'] = entity.serviceName;
  data['timeST'] = entity.timeST;
  data['timeET'] = entity.timeET;
  data['timeCheck'] = entity.timeCheck;
  data['timeUnit'] = entity.timeUnit;
  data['timeSum'] = entity.timeSum;
  data['timeUsed'] = entity.timeUsed;
  data['timeRest'] = entity.timeRest;
  return data;
}
