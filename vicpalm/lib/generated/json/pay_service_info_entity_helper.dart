import 'package:com_weclubbing_vicpalm/routes/settle_in/models/pay_service_info_entity.dart';

payServiceInfoEntityFromJson(
    PayServiceInfoEntity data, Map<String, dynamic> json) {
  if (json['timeST'] != null) {
    data.timeST = json['timeST'] is String
        ? int.tryParse(json['timeST'])
        : json['timeST'].toInt();
  }
  if (json['timeCheck'] != null) {
    data.timeCheck = json['timeCheck'] is String
        ? int.tryParse(json['timeCheck'])
        : json['timeCheck'].toInt();
  }
  if (json['timeUsed'] != null) {
    data.timeUsed = json['timeUsed'] is String
        ? double.tryParse(json['timeUsed'])
        : json['timeUsed'].toDouble();
  }
  if (json['serviceCode'] != null) {
    data.serviceCode = json['serviceCode'].toString();
  }
  if (json['accountType'] != null) {
    data.accountType = json['accountType'].toString();
  }
  if (json['serviceName'] != null) {
    data.serviceName = json['serviceName'].toString();
  }
  if (json['timeRest'] != null) {
    data.timeRest = json['timeRest'] is String
        ? double.tryParse(json['timeRest'])
        : json['timeRest'].toDouble();
  }
  if (json['timeET'] != null) {
    data.timeET = json['timeET'] is String
        ? int.tryParse(json['timeET'])
        : json['timeET'].toInt();
  }
  if (json['timeSum'] != null) {
    data.timeSum = json['timeSum'] is String
        ? double.tryParse(json['timeSum'])
        : json['timeSum'].toDouble();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['account'] != null) {
    data.account = json['account'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['timeUnit'] != null) {
    data.timeUnit = json['timeUnit'].toString();
  }
  return data;
}

Map<String, dynamic> payServiceInfoEntityToJson(PayServiceInfoEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['timeST'] = entity.timeST;
  data['timeCheck'] = entity.timeCheck;
  data['timeUsed'] = entity.timeUsed;
  data['serviceCode'] = entity.serviceCode;
  data['accountType'] = entity.accountType;
  data['serviceName'] = entity.serviceName;
  data['timeRest'] = entity.timeRest;
  data['timeET'] = entity.timeET;
  data['timeSum'] = entity.timeSum;
  data['id'] = entity.id;
  data['account'] = entity.account;
  data['status'] = entity.status;
  data['timeUnit'] = entity.timeUnit;
  return data;
}
