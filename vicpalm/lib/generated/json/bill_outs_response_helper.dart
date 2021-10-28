import 'package:com_weclubbing_vicpalm/routes/user/models/profit/bill_outs_response.dart';

billOutsResponseFromJson(BillOutsResponse data, Map<String, dynamic> json) {
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => BillOutsResponseList().fromJson(v))
        .toList();
  }
  if (json['index'] != null) {
    data.index = json['index'] is String
        ? int.tryParse(json['index'])
        : json['index'].toInt();
  }
  if (json['limit'] != null) {
    data.limit = json['limit'] is String
        ? int.tryParse(json['limit'])
        : json['limit'].toInt();
  }
  if (json['page'] != null) {
    data.page = json['page'] is String
        ? int.tryParse(json['page'])
        : json['page'].toInt();
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  return data;
}

Map<String, dynamic> billOutsResponseToJson(BillOutsResponse entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['condition'] = entity.condition;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['jumpEnable'] = entity.jumpEnable;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  return data;
}

billOutsResponseListFromJson(
    BillOutsResponseList data, Map<String, dynamic> json) {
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
  if (json['realAmount'] != null) {
    data.realAmount = json['realAmount'] is String
        ? int.tryParse(json['realAmount'])
        : json['realAmount'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['bankCard'] != null) {
    data.bankCard = json['bankCard'].toString();
  }
  if (json['bankName'] != null) {
    data.bankName = json['bankName'].toString();
  }
  if (json['bank'] != null) {
    data.bank = json['bank'].toString();
  }
  if (json['bankCode'] != null) {
    data.bankCode = json['bankCode'].toString();
  }
  if (json['isCompanyAccount'] != null) {
    data.isCompanyAccount = json['isCompanyAccount'] is String
        ? int.tryParse(json['isCompanyAccount'])
        : json['isCompanyAccount'].toInt();
  }
  if (json['channel'] != null) {
    data.channel = json['channel'].toString();
  }
  if (json['trxNo'] != null) {
    data.trxNo = json['trxNo'].toString();
  }
  if (json['result'] != null) {
    data.result = json['result'].toString();
  }
  if (json['memo'] != null) {
    data.memo = json['memo'].toString();
  }
  if (json['transferAmount'] != null) {
    data.transferAmount = json['transferAmount'] is String
        ? int.tryParse(json['transferAmount'])
        : json['transferAmount'].toInt();
  }
  if (json['taxes'] != null) {
    data.taxes = json['taxes'] is String
        ? int.tryParse(json['taxes'])
        : json['taxes'].toInt();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['channelEnum'] != null) {
    data.channelEnum = json['channelEnum'].toString();
  }
  if (json['totalAmountYuan'] != null) {
    data.totalAmountYuan = json['totalAmountYuan'].toString();
  }
  if (json['isCompanyAccountEnum'] != null) {
    data.isCompanyAccountEnum = json['isCompanyAccountEnum'].toString();
  }
  if (json['serviceAmountYuan'] != null) {
    data.serviceAmountYuan = json['serviceAmountYuan'].toString();
  }
  if (json['totalServiceAmountYuan'] != null) {
    data.totalServiceAmountYuan = json['totalServiceAmountYuan'].toString();
  }
  if (json['realAmountYuan'] != null) {
    data.realAmountYuan = json['realAmountYuan'].toString();
  }
  if (json['isCompanyAccountName'] != null) {
    data.isCompanyAccountName = json['isCompanyAccountName'].toString();
  }
  if (json['taxesYuan'] != null) {
    data.taxesYuan = json['taxesYuan'].toString();
  }
  if (json['channelName'] != null) {
    data.channelName = json['channelName'].toString();
  }
  return data;
}

Map<String, dynamic> billOutsResponseListToJson(BillOutsResponseList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['userId'] = entity.userId;
  data['totalAmount'] = entity.totalAmount;
  data['serviceAmount'] = entity.serviceAmount;
  data['realAmount'] = entity.realAmount;
  data['name'] = entity.name;
  data['bankCard'] = entity.bankCard;
  data['bankName'] = entity.bankName;
  data['bank'] = entity.bank;
  data['bankCode'] = entity.bankCode;
  data['isCompanyAccount'] = entity.isCompanyAccount;
  data['channel'] = entity.channel;
  data['trxNo'] = entity.trxNo;
  data['result'] = entity.result;
  data['memo'] = entity.memo;
  data['transferAmount'] = entity.transferAmount;
  data['taxes'] = entity.taxes;
  data['statusName'] = entity.statusName;
  data['channelEnum'] = entity.channelEnum;
  data['totalAmountYuan'] = entity.totalAmountYuan;
  data['isCompanyAccountEnum'] = entity.isCompanyAccountEnum;
  data['serviceAmountYuan'] = entity.serviceAmountYuan;
  data['totalServiceAmountYuan'] = entity.totalServiceAmountYuan;
  data['realAmountYuan'] = entity.realAmountYuan;
  data['isCompanyAccountName'] = entity.isCompanyAccountName;
  data['taxesYuan'] = entity.taxesYuan;
  data['channelName'] = entity.channelName;
  return data;
}
