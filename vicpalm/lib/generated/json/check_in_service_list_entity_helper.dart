import 'package:com_weclubbing_vicpalm/routes/check_in/models/check_in_service_list_entity.dart';

checkInServiceListEntityFromJson(
    CheckInServiceListEntity data, Map<String, dynamic> json) {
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
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['feep'] != null) {
    data.feep = json['feep'] is String
        ? int.tryParse(json['feep'])
        : json['feep'].toInt();
  }
  if (json['timeField'] != null) {
    data.timeField = json['timeField'] is String
        ? int.tryParse(json['timeField'])
        : json['timeField'].toInt();
  }
  if (json['timeValue'] != null) {
    data.timeValue = json['timeValue'] is String
        ? int.tryParse(json['timeValue'])
        : json['timeValue'].toInt();
  }
  if (json['timeType'] != null) {
    data.timeType = json['timeType'].toString();
  }
  if (json['timeTypeName'] != null) {
    data.timeTypeName = json['timeTypeName'].toString();
  }
  if (json['timeText'] != null) {
    data.timeText = json['timeText'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['ticketCode'] != null) {
    data.ticketCode = json['ticketCode'].toString();
  }
  if (json['promoterSettleIncomeId'] != null) {
    data.promoterSettleIncomeId = json['promoterSettleIncomeId'].toString();
  }
  if (json['timeCheck'] != null) {
    data.timeCheck = json['timeCheck'] is String
        ? int.tryParse(json['timeCheck'])
        : json['timeCheck'].toInt();
  }
  return data;
}

Map<String, dynamic> checkInServiceListEntityToJson(
    CheckInServiceListEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['hidden'] = entity.hidden;
  data['type'] = entity.type;
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['sort'] = entity.sort;
  data['fee'] = entity.fee;
  data['feep'] = entity.feep;
  data['timeField'] = entity.timeField;
  data['timeValue'] = entity.timeValue;
  data['timeType'] = entity.timeType;
  data['timeTypeName'] = entity.timeTypeName;
  data['timeText'] = entity.timeText;
  data['title'] = entity.title;
  data['description'] = entity.description;
  data['ticketCode'] = entity.ticketCode;
  data['promoterSettleIncomeId'] = entity.promoterSettleIncomeId;
  data['timeCheck'] = entity.timeCheck;
  return data;
}
