import 'package:com_weclubbing_vicpalm/routes/payment/models/pay_package_response_entity.dart';

payPackageResponseDataFromJson(
    PayPackageResponseData data, Map<String, dynamic> json) {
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
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['trxNo'] != null) {
    data.trxNo = json['trxNo'];
  }
  if (json['result'] != null) {
    data.result = json['result'];
  }
  if (json['memo'] != null) {
    data.memo = json['memo'].toString();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'] is String
        ? int.tryParse(json['userId'])
        : json['userId'].toInt();
  }
  if (json['user'] != null) {
    data.user = json['user'];
  }
  if (json['settlements'] != null) {
    data.settlements = json['settlements'];
  }
  if (json['notifyUrl'] != null) {
    data.notifyUrl = json['notifyUrl'].toString();
  }
  if (json['channelEnum'] != null) {
    data.channelEnum = json['channelEnum'].toString();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['totalAmountYuan'] != null) {
    data.totalAmountYuan = json['totalAmountYuan'].toString();
  }
  if (json['channelName'] != null) {
    data.channelName = json['channelName'].toString();
  }
  if (json['serviceAmountYuan'] != null) {
    data.serviceAmountYuan = json['serviceAmountYuan'].toString();
  }
  return data;
}

Map<String, dynamic> payPackageResponseDataToJson(
    PayPackageResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['totalAmount'] = entity.totalAmount;
  data['serviceAmount'] = entity.serviceAmount;
  data['channel'] = entity.channel;
  data['trxNo'] = entity.trxNo;
  data['result'] = entity.result;
  data['memo'] = entity.memo;
  data['userId'] = entity.userId;
  data['user'] = entity.user;
  data['settlements'] = entity.settlements;
  data['notifyUrl'] = entity.notifyUrl;
  data['channelEnum'] = entity.channelEnum;
  data['statusName'] = entity.statusName;
  data['totalAmountYuan'] = entity.totalAmountYuan;
  data['channelName'] = entity.channelName;
  data['serviceAmountYuan'] = entity.serviceAmountYuan;
  return data;
}
