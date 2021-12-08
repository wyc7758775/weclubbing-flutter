import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_can_services_entity.dart';

feePayCanServicesEntityFromJson(
    FeePayCanServicesEntity data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['parent'] != null) {
    data.parent = json['parent'];
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['hidden'] != null) {
    data.hidden = json['hidden'] is String
        ? int.tryParse(json['hidden'])
        : json['hidden'].toInt();
  }
  if (json['feep'] != null) {
    data.feep = json['feep'].toString();
  }
  if (json['fee'] != null) {
    data.fee = json['fee'].toString();
  }
  if (json['promoterSettleIncomeId'] != null) {
    data.promoterSettleIncomeId = json['promoterSettleIncomeId'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['timeType'] != null) {
    data.timeType = json['timeType'].toString();
  }
  if (json['timeTypeName'] != null) {
    data.timeTypeName = json['timeTypeName'].toString();
  }
  if (json['timeValue'] != null) {
    data.timeValue = json['timeValue'] is String
        ? int.tryParse(json['timeValue'])
        : json['timeValue'].toInt();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['products'] != null) {
    data.products = json['products'];
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['ticketCode'] != null) {
    data.ticketCode = json['ticketCode'].toString();
  }
  if (json['timeCheck'] != null) {
    data.timeCheck = json['timeCheck'] is String
        ? int.tryParse(json['timeCheck'])
        : json['timeCheck'].toInt();
  }
  if (json['level'] != null) {
    data.level = json['level'] is String
        ? int.tryParse(json['level'])
        : json['level'].toInt();
  }
  if (json['timeField'] != null) {
    data.timeField = json['timeField'] is String
        ? int.tryParse(json['timeField'])
        : json['timeField'].toInt();
  }
  if (json['optional'] != null) {
    data.optional = json['optional'];
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['parentName'] != null) {
    data.parentName = json['parentName'];
  }
  if (json['nodes'] != null) {
    data.nodes = (json['nodes'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['timeText'] != null) {
    data.timeText = json['timeText'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['choose'] != null) {
    data.choose = json['choose'];
  }
  if (json['show'] != null) {
    data.show = json['show'];
  }
  return data;
}

Map<String, dynamic> feePayCanServicesEntityToJson(
    FeePayCanServicesEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['parent'] = entity.parent;
  data['code'] = entity.code;
  data['hidden'] = entity.hidden;
  data['feep'] = entity.feep;
  data['fee'] = entity.fee;
  data['promoterSettleIncomeId'] = entity.promoterSettleIncomeId;
  data['description'] = entity.description;
  data['timeType'] = entity.timeType;
  data['timeTypeName'] = entity.timeTypeName;
  data['timeValue'] = entity.timeValue;
  data['title'] = entity.title;
  data['type'] = entity.type;
  data['products'] = entity.products;
  data['createdTime'] = entity.createdTime;
  data['id'] = entity.id;
  data['ticketCode'] = entity.ticketCode;
  data['timeCheck'] = entity.timeCheck;
  data['level'] = entity.level;
  data['timeField'] = entity.timeField;
  data['optional'] = entity.optional;
  data['sort'] = entity.sort;
  data['parentName'] = entity.parentName;
  data['nodes'] = entity.nodes;
  data['timeText'] = entity.timeText;
  data['name'] = entity.name;
  data['choose'] = entity.choose;
  data['show'] = entity.show;
  return data;
}
