import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_arrival_info.dart';

unArrivalInfoFromJson(UnArrivalInfo data, Map<String, dynamic> json) {
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? double.tryParse(json['createdTime'])
        : json['createdTime'].toDouble();
  }
  if (json['settledTime'] != null) {
    data.settledTime = json['settledTime'] is String
        ? double.tryParse(json['settledTime'])
        : json['settledTime'].toDouble();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['amount'] != null) {
    data.amount = json['amount'] is String
        ? double.tryParse(json['amount'])
        : json['amount'].toDouble();
  }
  if (json['memo'] != null) {
    data.memo = json['memo'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['relationCode'] != null) {
    data.relationCode = json['relationCode'].toString();
  }
  if (json['productUrl'] != null) {
    data.productUrl = json['productUrl'].toString();
  }
  if (json['summary'] != null) {
    data.summary = json['summary'].toString();
  }
  return data;
}

Map<String, dynamic> unArrivalInfoToJson(UnArrivalInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['createdTime'] = entity.createdTime;
  data['settledTime'] = entity.settledTime;
  data['userId'] = entity.userId;
  data['amount'] = entity.amount;
  data['memo'] = entity.memo;
  data['type'] = entity.type;
  data['relationCode'] = entity.relationCode;
  data['productUrl'] = entity.productUrl;
  data['summary'] = entity.summary;
  return data;
}
