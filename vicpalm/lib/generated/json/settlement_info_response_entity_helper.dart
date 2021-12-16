import 'package:com_weclubbing_vicpalm/routes/payment/models/settlement_info_response_entity.dart';

settlementInfoResponseDataFromJson(
    SettlementInfoResponseData data, Map<String, dynamic> json) {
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
  if (json['userId'] != null) {
    data.userId = json['userId'] is String
        ? int.tryParse(json['userId'])
        : json['userId'].toInt();
  }
  if (json['user'] != null) {
    data.user = json['user'];
  }
  if (json['tradingTime'] != null) {
    data.tradingTime = json['tradingTime'] is String
        ? int.tryParse(json['tradingTime'])
        : json['tradingTime'].toInt();
  }
  if (json['settledTime'] != null) {
    data.settledTime = json['settledTime'] is String
        ? int.tryParse(json['settledTime'])
        : json['settledTime'].toInt();
  }
  if (json['amount'] != null) {
    data.amount = json['amount'] is String
        ? int.tryParse(json['amount'])
        : json['amount'].toInt();
  }
  if (json['serviceAmount'] != null) {
    data.serviceAmount = json['serviceAmount'] is String
        ? int.tryParse(json['serviceAmount'])
        : json['serviceAmount'].toInt();
  }
  if (json['tax'] != null) {
    data.tax =
        json['tax'] is String ? int.tryParse(json['tax']) : json['tax'].toInt();
  }
  if (json['memo'] != null) {
    data.memo = json['memo'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['trxNo'] != null) {
    data.trxNo = json['trxNo'];
  }
  if (json['relationType'] != null) {
    data.relationType = json['relationType'].toString();
  }
  if (json['relationCode'] != null) {
    data.relationCode = json['relationCode'].toString();
  }
  if (json['relation'] != null) {
    data.relation = json['relation'];
  }
  if (json['summary'] != null) {
    data.summary = json['summary'];
  }
  if (json['picture'] != null) {
    data.picture = json['picture'];
  }
  if (json['batchNum'] != null) {
    data.batchNum = json['batchNum'].toString();
  }
  if (json['isSearchable'] != null) {
    data.isSearchable = json['isSearchable'] is String
        ? int.tryParse(json['isSearchable'])
        : json['isSearchable'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['reviewStatus'] != null) {
    data.reviewStatus = json['reviewStatus'] is String
        ? int.tryParse(json['reviewStatus'])
        : json['reviewStatus'].toInt();
  }
  if (json['result'] != null) {
    data.result = json['result'];
  }
  if (json['billoutCode'] != null) {
    data.billoutCode = json['billoutCode'];
  }
  if (json['role'] != null) {
    data.role = json['role'].toString();
  }
  if (json['isManual'] != null) {
    data.isManual = json['isManual'] is String
        ? int.tryParse(json['isManual'])
        : json['isManual'].toInt();
  }
  if (json['notifyUrl'] != null) {
    data.notifyUrl = json['notifyUrl'].toString();
  }
  if (json['isReaded'] != null) {
    data.isReaded = json['isReaded'] is String
        ? int.tryParse(json['isReaded'])
        : json['isReaded'].toInt();
  }
  if (json['payMode'] != null) {
    data.payMode = json['payMode'].toString();
  }
  if (json['isTransfer'] != null) {
    data.isTransfer = json['isTransfer'] is String
        ? int.tryParse(json['isTransfer'])
        : json['isTransfer'].toInt();
  }
  if (json['miniProgram'] != null) {
    data.miniProgram = json['miniProgram'];
  }
  if (json['allianceCode'] != null) {
    data.allianceCode = json['allianceCode'];
  }
  if (json['mchId'] != null) {
    data.mchId = json['mchId'];
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['roleEnum'] != null) {
    data.roleEnum = json['roleEnum'].toString();
  }
  if (json['channelEnum'] != null) {
    data.channelEnum = json['channelEnum'].toString();
  }
  if (json['relationTypeEnum'] != null) {
    data.relationTypeEnum = json['relationTypeEnum'].toString();
  }
  if (json['payModeName'] != null) {
    data.payModeName = json['payModeName'].toString();
  }
  if (json['taxEnum'] != null) {
    data.taxEnum = json['taxEnum'].toString();
  }
  if (json['reviewStatusEnum'] != null) {
    data.reviewStatusEnum = json['reviewStatusEnum'].toString();
  }
  if (json['isManualEnum'] != null) {
    data.isManualEnum = json['isManualEnum'].toString();
  }
  if (json['amountYuan'] != null) {
    data.amountYuan = json['amountYuan'].toString();
  }
  if (json['batchName'] != null) {
    data.batchName = json['batchName'].toString();
  }
  if (json['relationTypeName'] != null) {
    data.relationTypeName = json['relationTypeName'].toString();
  }
  if (json['isSearchableEnum'] != null) {
    data.isSearchableEnum = json['isSearchableEnum'].toString();
  }
  if (json['timeup'] != null) {
    data.timeup = json['timeup'];
  }
  if (json['reviewStatusName'] != null) {
    data.reviewStatusName = json['reviewStatusName'].toString();
  }
  if (json['channelName'] != null) {
    data.channelName = json['channelName'].toString();
  }
  if (json['serviceAmountYuan'] != null) {
    data.serviceAmountYuan = json['serviceAmountYuan'].toString();
  }
  if (json['realAmountYuan'] != null) {
    data.realAmountYuan = json['realAmountYuan'].toString();
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  return data;
}

Map<String, dynamic> settlementInfoResponseDataToJson(
    SettlementInfoResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['userId'] = entity.userId;
  data['user'] = entity.user;
  data['tradingTime'] = entity.tradingTime;
  data['settledTime'] = entity.settledTime;
  data['amount'] = entity.amount;
  data['serviceAmount'] = entity.serviceAmount;
  data['tax'] = entity.tax;
  data['memo'] = entity.memo;
  data['type'] = entity.type;
  data['trxNo'] = entity.trxNo;
  data['relationType'] = entity.relationType;
  data['relationCode'] = entity.relationCode;
  data['relation'] = entity.relation;
  data['summary'] = entity.summary;
  data['picture'] = entity.picture;
  data['batchNum'] = entity.batchNum;
  data['isSearchable'] = entity.isSearchable;
  data['channel'] = entity.channel;
  data['reviewStatus'] = entity.reviewStatus;
  data['result'] = entity.result;
  data['billoutCode'] = entity.billoutCode;
  data['role'] = entity.role;
  data['isManual'] = entity.isManual;
  data['notifyUrl'] = entity.notifyUrl;
  data['isReaded'] = entity.isReaded;
  data['payMode'] = entity.payMode;
  data['isTransfer'] = entity.isTransfer;
  data['miniProgram'] = entity.miniProgram;
  data['allianceCode'] = entity.allianceCode;
  data['mchId'] = entity.mchId;
  data['statusName'] = entity.statusName;
  data['roleEnum'] = entity.roleEnum;
  data['channelEnum'] = entity.channelEnum;
  data['relationTypeEnum'] = entity.relationTypeEnum;
  data['payModeName'] = entity.payModeName;
  data['taxEnum'] = entity.taxEnum;
  data['reviewStatusEnum'] = entity.reviewStatusEnum;
  data['isManualEnum'] = entity.isManualEnum;
  data['amountYuan'] = entity.amountYuan;
  data['batchName'] = entity.batchName;
  data['relationTypeName'] = entity.relationTypeName;
  data['isSearchableEnum'] = entity.isSearchableEnum;
  data['timeup'] = entity.timeup;
  data['reviewStatusName'] = entity.reviewStatusName;
  data['channelName'] = entity.channelName;
  data['serviceAmountYuan'] = entity.serviceAmountYuan;
  data['realAmountYuan'] = entity.realAmountYuan;
  data['typeName'] = entity.typeName;
  return data;
}
