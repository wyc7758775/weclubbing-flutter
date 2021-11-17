import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';

feePayInfoEntityFromJson(FeePayInfoEntity data, Map<String, dynamic> json) {
  if (json['payDetail'] != null) {
    data.payDetail = FeePayInfoPayDetail().fromJson(json['payDetail']);
  }
  if (json['payServices'] != null) {
    data.payServices = json['payServices'];
  }
  if (json['services'] != null) {
    data.services = (json['services'] as List)
        .map((v) => FeePayInfoServices().fromJson(v))
        .toList();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => FeePayInfoList().fromJson(v))
        .toList();
  }
  if (json['online'] != null) {
    data.online = json['online'] is String
        ? int.tryParse(json['online'])
        : json['online'].toInt();
  }
  if (json['offline'] != null) {
    data.offline = json['offline'] is String
        ? int.tryParse(json['offline'])
        : json['offline'].toInt();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['errorMessage'] != null) {
    data.errorMessage = json['errorMessage'];
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['protocol'] != null) {
    data.protocol = json['protocol'];
  }
  if (json['agreement'] != null) {
    data.agreement = json['agreement'];
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  if (json['merchant'] != null) {
    data.merchant = json['merchant'] is String
        ? int.tryParse(json['merchant'])
        : json['merchant'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
  }
  if (json['stepOnlineOnce'] != null) {
    data.stepOnlineOnce = json['stepOnlineOnce'] is String
        ? int.tryParse(json['stepOnlineOnce'])
        : json['stepOnlineOnce'].toInt();
  }
  if (json['stepOnlineMore'] != null) {
    data.stepOnlineMore = json['stepOnlineMore'] is String
        ? int.tryParse(json['stepOnlineMore'])
        : json['stepOnlineMore'].toInt();
  }
  if (json['stepOfflineOnce'] != null) {
    data.stepOfflineOnce = json['stepOfflineOnce'] is String
        ? int.tryParse(json['stepOfflineOnce'])
        : json['stepOfflineOnce'].toInt();
  }
  if (json['stepDeposit'] != null) {
    data.stepDeposit = json['stepDeposit'] is String
        ? int.tryParse(json['stepDeposit'])
        : json['stepDeposit'].toInt();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['stepFee'] != null) {
    data.stepFee = json['stepFee'] is String
        ? int.tryParse(json['stepFee'])
        : json['stepFee'].toInt();
  }
  if (json['mainStoreCode'] != null) {
    data.mainStoreCode = json['mainStoreCode'].toString();
  }
  if (json['text'] != null) {
    data.text = json['text'].toString();
  }
  if (json['ticketErrorCode'] != null) {
    data.ticketErrorCode = json['ticketErrorCode'].toString();
  }
  return data;
}

Map<String, dynamic> feePayInfoEntityToJson(FeePayInfoEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['payDetail'] = entity.payDetail?.toJson();
  data['payServices'] = entity.payServices;
  data['services'] = entity.services?.map((v) => v.toJson())?.toList();
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['online'] = entity.online;
  data['offline'] = entity.offline;
  data['merchantType'] = entity.merchantType;
  data['type'] = entity.type;
  data['errorMessage'] = entity.errorMessage;
  data['url'] = entity.url;
  data['protocol'] = entity.protocol;
  data['agreement'] = entity.agreement;
  data['promoterCode'] = entity.promoterCode;
  data['merchant'] = entity.merchant;
  data['channel'] = entity.channel;
  data['ultimate'] = entity.ultimate;
  data['stepOnlineOnce'] = entity.stepOnlineOnce;
  data['stepOnlineMore'] = entity.stepOnlineMore;
  data['stepOfflineOnce'] = entity.stepOfflineOnce;
  data['stepDeposit'] = entity.stepDeposit;
  data['fee'] = entity.fee;
  data['stepFee'] = entity.stepFee;
  data['mainStoreCode'] = entity.mainStoreCode;
  data['text'] = entity.text;
  data['ticketErrorCode'] = entity.ticketErrorCode;
  return data;
}

feePayInfoPayDetailFromJson(
    FeePayInfoPayDetail data, Map<String, dynamic> json) {
  if (json['json'] != null) {
    data.json = json['json'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['img'] != null) {
    data.img = json['img'].toString();
  }
  if (json['imgBtn'] != null) {
    data.imgBtn = json['imgBtn'].toString();
  }
  if (json['protocol'] != null) {
    data.protocol = json['protocol'];
  }
  if (json['agreement'] != null) {
    data.agreement = json['agreement'];
  }
  if (json['roleName'] != null) {
    data.roleName = json['roleName'].toString();
  }
  if (json['labelPay'] != null) {
    data.labelPay = json['labelPay'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  if (json['typeText'] != null) {
    data.typeText = json['typeText'].toString();
  }
  if (json['typeTime'] != null) {
    data.typeTime = json['typeTime'].toString();
  }
  if (json['timeField'] != null) {
    data.timeField = json['timeField'] is String
        ? int.tryParse(json['timeField'])
        : json['timeField'].toInt();
  }
  if (json['typeOff'] != null) {
    data.typeOff = json['typeOff'] is String
        ? int.tryParse(json['typeOff'])
        : json['typeOff'].toInt();
  }
  if (json['feeRaw'] != null) {
    data.feeRaw = json['feeRaw'] is String
        ? int.tryParse(json['feeRaw'])
        : json['feeRaw'].toInt();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['feeValue'] != null) {
    data.feeValue = json['feeValue'] is String
        ? int.tryParse(json['feeValue'])
        : json['feeValue'].toInt();
  }
  if (json['feeValid'] != null) {
    data.feeValid = json['feeValid'] is String
        ? int.tryParse(json['feeValid'])
        : json['feeValid'].toInt();
  }
  if (json['settle'] != null) {
    data.settle = json['settle'] is String
        ? int.tryParse(json['settle'])
        : json['settle'].toInt();
  }
  if (json['promoterSettleIncomeId'] != null) {
    data.promoterSettleIncomeId = json['promoterSettleIncomeId'].toString();
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  if (json['ticketCode'] != null) {
    data.ticketCode = json['ticketCode'].toString();
  }
  if (json['ticketErrorCode'] != null) {
    data.ticketErrorCode = json['ticketErrorCode'].toString();
  }
  if (json['ticketError'] != null) {
    data.ticketError = json['ticketError'];
  }
  if (json['mainStoreCode'] != null) {
    data.mainStoreCode = json['mainStoreCode'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['groupName'] != null) {
    data.groupName = json['groupName'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['groupIcon'] != null) {
    data.groupIcon = json['groupIcon'].toString();
  }
  if (json['imgItem'] != null) {
    data.imgItem = json['imgItem'].toString();
  }
  if (json['merchant'] != null) {
    data.merchant = json['merchant'] is String
        ? int.tryParse(json['merchant'])
        : json['merchant'].toInt();
  }
  if (json['ultimate'] != null) {
    data.ultimate = json['ultimate'] is String
        ? int.tryParse(json['ultimate'])
        : json['ultimate'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'] is String
        ? int.tryParse(json['channel'])
        : json['channel'].toInt();
  }
  return data;
}

Map<String, dynamic> feePayInfoPayDetailToJson(FeePayInfoPayDetail entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['json'] = entity.json;
  data['merchantType'] = entity.merchantType;
  data['url'] = entity.url;
  data['img'] = entity.img;
  data['imgBtn'] = entity.imgBtn;
  data['protocol'] = entity.protocol;
  data['agreement'] = entity.agreement;
  data['roleName'] = entity.roleName;
  data['labelPay'] = entity.labelPay;
  data['name'] = entity.name;
  data['type'] = entity.type;
  data['typeName'] = entity.typeName;
  data['typeText'] = entity.typeText;
  data['typeTime'] = entity.typeTime;
  data['timeField'] = entity.timeField;
  data['typeOff'] = entity.typeOff;
  data['feeRaw'] = entity.feeRaw;
  data['fee'] = entity.fee;
  data['feeValue'] = entity.feeValue;
  data['feeValid'] = entity.feeValid;
  data['settle'] = entity.settle;
  data['promoterSettleIncomeId'] = entity.promoterSettleIncomeId;
  data['promoterCode'] = entity.promoterCode;
  data['ticketCode'] = entity.ticketCode;
  data['ticketErrorCode'] = entity.ticketErrorCode;
  data['ticketError'] = entity.ticketError;
  data['mainStoreCode'] = entity.mainStoreCode;
  data['title'] = entity.title;
  data['groupName'] = entity.groupName;
  data['description'] = entity.description;
  data['groupIcon'] = entity.groupIcon;
  data['imgItem'] = entity.imgItem;
  data['merchant'] = entity.merchant;
  data['ultimate'] = entity.ultimate;
  data['channel'] = entity.channel;
  return data;
}

feePayInfoServicesFromJson(FeePayInfoServices data, Map<String, dynamic> json) {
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
  if (json['products'] != null) {
    data.products = json['products'];
  }
  if (json['promoterSettleIncomeId'] != null) {
    data.promoterSettleIncomeId = json['promoterSettleIncomeId'].toString();
  }
  if (json['timeCheck'] != null) {
    data.timeCheck = json['timeCheck'] is String
        ? int.tryParse(json['timeCheck'])
        : json['timeCheck'].toInt();
  }
  if (json['parent'] != null) {
    data.parent = json['parent'];
  }
  if (json['parentName'] != null) {
    data.parentName = json['parentName'];
  }
  if (json['level'] != null) {
    data.level = json['level'] is String
        ? int.tryParse(json['level'])
        : json['level'].toInt();
  }
  if (json['nodes'] != null) {
    data.nodes = (json['nodes'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['optional'] != null) {
    data.optional = json['optional'];
  }
  return data;
}

Map<String, dynamic> feePayInfoServicesToJson(FeePayInfoServices entity) {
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
  data['products'] = entity.products;
  data['promoterSettleIncomeId'] = entity.promoterSettleIncomeId;
  data['timeCheck'] = entity.timeCheck;
  data['parent'] = entity.parent;
  data['parentName'] = entity.parentName;
  data['level'] = entity.level;
  data['nodes'] = entity.nodes;
  data['optional'] = entity.optional;
  return data;
}

feePayInfoListFromJson(FeePayInfoList data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['feeRaw'] != null) {
    data.feeRaw = json['feeRaw'] is String
        ? int.tryParse(json['feeRaw'])
        : json['feeRaw'].toInt();
  }
  if (json['text'] != null) {
    data.text = json['text'].toString();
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
  if (json['timeField'] != null) {
    data.timeField = json['timeField'] is String
        ? int.tryParse(json['timeField'])
        : json['timeField'].toInt();
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  if (json['ticketCode'] != null) {
    data.ticketCode = json['ticketCode'].toString();
  }
  return data;
}

Map<String, dynamic> feePayInfoListToJson(FeePayInfoList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['name'] = entity.name;
  data['fee'] = entity.fee;
  data['feeRaw'] = entity.feeRaw;
  data['text'] = entity.text;
  data['timeType'] = entity.timeType;
  data['timeTypeName'] = entity.timeTypeName;
  data['timeValue'] = entity.timeValue;
  data['timeField'] = entity.timeField;
  data['promoterCode'] = entity.promoterCode;
  data['ticketCode'] = entity.ticketCode;
  return data;
}
