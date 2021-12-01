import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_renew_entity.dart';

feePayRenewEntityFromJson(FeePayRenewEntity data, Map<String, dynamic> json) {
  if (json['img'] != null) {
    data.img = json['img'].toString();
  }
  if (json['agreement'] != null) {
    data.agreement = json['agreement'];
  }
  if (json['imgBtn'] != null) {
    data.imgBtn = json['imgBtn'].toString();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  if (json['defaultSelect'] != null) {
    data.defaultSelect =
        FeePayRenewDefaultSelect().fromJson(json['defaultSelect']);
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['merchant'] != null) {
    data.merchant = json['merchant'] is String
        ? int.tryParse(json['merchant'])
        : json['merchant'].toInt();
  }
  if (json['imgItem'] != null) {
    data.imgItem = json['imgItem'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['feeRaw'] != null) {
    data.feeRaw = json['feeRaw'] is String
        ? int.tryParse(json['feeRaw'])
        : json['feeRaw'].toInt();
  }
  if (json['groupIcon'] != null) {
    data.groupIcon = json['groupIcon'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['offline'] != null) {
    data.offline = json['offline'] is String
        ? int.tryParse(json['offline'])
        : json['offline'].toInt();
  }
  if (json['groupName'] != null) {
    data.groupName = json['groupName'].toString();
  }
  if (json['protocol'] != null) {
    data.protocol = json['protocol'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['roleName'] != null) {
    data.roleName = json['roleName'].toString();
  }
  if (json['online'] != null) {
    data.online = json['online'] is String
        ? int.tryParse(json['online'])
        : json['online'].toInt();
  }
  if (json['text'] != null) {
    data.text = json['text'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  return data;
}

Map<String, dynamic> feePayRenewEntityToJson(FeePayRenewEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['img'] = entity.img;
  data['agreement'] = entity.agreement;
  data['imgBtn'] = entity.imgBtn;
  data['ultimate'] = entity.ultimate;
  data['fee'] = entity.fee;
  data['channel'] = entity.channel;
  data['typeName'] = entity.typeName;
  data['defaultSelect'] = entity.defaultSelect?.toJson();
  data['description'] = entity.description;
  data['merchant'] = entity.merchant;
  data['imgItem'] = entity.imgItem;
  data['title'] = entity.title;
  data['type'] = entity.type;
  data['feeRaw'] = entity.feeRaw;
  data['groupIcon'] = entity.groupIcon;
  data['url'] = entity.url;
  data['offline'] = entity.offline;
  data['groupName'] = entity.groupName;
  data['protocol'] = entity.protocol;
  data['name'] = entity.name;
  data['roleName'] = entity.roleName;
  data['online'] = entity.online;
  data['text'] = entity.text;
  data['merchantType'] = entity.merchantType;
  return data;
}

feePayRenewDefaultSelectFromJson(
    FeePayRenewDefaultSelect data, Map<String, dynamic> json) {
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
    data.feep = json['feep'] is String
        ? int.tryParse(json['feep'])
        : json['feep'].toInt();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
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
    data.nodes = json['nodes'];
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
  return data;
}

Map<String, dynamic> feePayRenewDefaultSelectToJson(
    FeePayRenewDefaultSelect entity) {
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
  return data;
}
