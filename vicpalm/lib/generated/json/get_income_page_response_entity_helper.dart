import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_income_page_response_entity.dart';

getIncomePageResponseDataFromJson(
    GetIncomePageResponseData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['payCode'] != null) {
    data.payCode = json['payCode'].toString();
  }
  if (json['settleType'] != null) {
    data.settleType = json['settleType'].toString();
  }
  if (json['income'] != null) {
    data.income = json['income'] is String
        ? int.tryParse(json['income'])
        : json['income'].toInt();
  }
  if (json['timeST'] != null) {
    data.timeST = json['timeST'] is String
        ? int.tryParse(json['timeST'])
        : json['timeST'].toInt();
  }
  if (json['timeIT'] != null) {
    data.timeIT = json['timeIT'] is String
        ? int.tryParse(json['timeIT'])
        : json['timeIT'].toInt();
  }
  if (json['timeET'] != null) {
    data.timeET = json['timeET'] is String
        ? int.tryParse(json['timeET'])
        : json['timeET'].toInt();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['typeName'] != null) {
    data.typeName = json['typeName'].toString();
  }
  if (json['merchantTypeName'] != null) {
    data.merchantTypeName = json['merchantTypeName'].toString();
  }
  if (json['payTypeName'] != null) {
    data.payTypeName = json['payTypeName'].toString();
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  if (json['fromUserId'] != null) {
    data.fromUserId = json['fromUserId'].toString();
  }
  if (json['minYearCount'] != null) {
    data.minYearCount = json['minYearCount'] is String
        ? int.tryParse(json['minYearCount'])
        : json['minYearCount'].toInt();
  }
  if (json['partner'] != null) {
    data.partner = json['partner'] is String
        ? int.tryParse(json['partner'])
        : json['partner'].toInt();
  }
  if (json['star'] != null) {
    data.star = json['star'] is String
        ? int.tryParse(json['star'])
        : json['star'].toInt();
  }
  if (json['ownerId'] != null) {
    data.ownerId = json['ownerId'];
  }
  if (json['ownerName'] != null) {
    data.ownerName = json['ownerName'];
  }
  if (json['ownerStatus'] != null) {
    data.ownerStatus = json['ownerStatus'] is String
        ? int.tryParse(json['ownerStatus'])
        : json['ownerStatus'].toInt();
  }
  if (json['ownerFiexd'] != null) {
    data.ownerFiexd = json['ownerFiexd'] is String
        ? int.tryParse(json['ownerFiexd'])
        : json['ownerFiexd'].toInt();
  }
  if (json['ownerYearCount'] != null) {
    data.ownerYearCount = json['ownerYearCount'] is String
        ? int.tryParse(json['ownerYearCount'])
        : json['ownerYearCount'].toInt();
  }
  if (json['ownerFeeSum'] != null) {
    data.ownerFeeSum = json['ownerFeeSum'] is String
        ? int.tryParse(json['ownerFeeSum'])
        : json['ownerFeeSum'].toInt();
  }
  if (json['ownerSuperId'] != null) {
    data.ownerSuperId = json['ownerSuperId'];
  }
  if (json['ownerSuperName'] != null) {
    data.ownerSuperName = json['ownerSuperName'];
  }
  if (json['ownerSuperStatus'] != null) {
    data.ownerSuperStatus = json['ownerSuperStatus'] is String
        ? int.tryParse(json['ownerSuperStatus'])
        : json['ownerSuperStatus'].toInt();
  }
  if (json['ownerSuperFiexd'] != null) {
    data.ownerSuperFiexd = json['ownerSuperFiexd'] is String
        ? int.tryParse(json['ownerSuperFiexd'])
        : json['ownerSuperFiexd'].toInt();
  }
  if (json['ownerSuperYearCount'] != null) {
    data.ownerSuperYearCount = json['ownerSuperYearCount'] is String
        ? int.tryParse(json['ownerSuperYearCount'])
        : json['ownerSuperYearCount'].toInt();
  }
  if (json['ownerSuperFeeSum'] != null) {
    data.ownerSuperFeeSum = json['ownerSuperFeeSum'] is String
        ? int.tryParse(json['ownerSuperFeeSum'])
        : json['ownerSuperFeeSum'].toInt();
  }
  if (json['minFeeSum'] != null) {
    data.minFeeSum = json['minFeeSum'] is String
        ? int.tryParse(json['minFeeSum'])
        : json['minFeeSum'].toInt();
  }
  if (json['minYearCountModel'] != null) {
    data.minYearCountModel = json['minYearCountModel'] is String
        ? int.tryParse(json['minYearCountModel'])
        : json['minYearCountModel'].toInt();
  }
  if (json['model'] != null) {
    data.model = json['model'].toString();
  }
  if (json['ownerTimeModel'] != null) {
    data.ownerTimeModel = json['ownerTimeModel'];
  }
  if (json['ownerSuperTimeModel'] != null) {
    data.ownerSuperTimeModel = json['ownerSuperTimeModel'];
  }
  if (json['ownerYearCountModel'] != null) {
    data.ownerYearCountModel = json['ownerYearCountModel'] is String
        ? int.tryParse(json['ownerYearCountModel'])
        : json['ownerYearCountModel'].toInt();
  }
  if (json['ownerFeeSumModel'] != null) {
    data.ownerFeeSumModel = json['ownerFeeSumModel'] is String
        ? int.tryParse(json['ownerFeeSumModel'])
        : json['ownerFeeSumModel'].toInt();
  }
  if (json['ownerSuperYearCountModel'] != null) {
    data.ownerSuperYearCountModel = json['ownerSuperYearCountModel'] is String
        ? int.tryParse(json['ownerSuperYearCountModel'])
        : json['ownerSuperYearCountModel'].toInt();
  }
  if (json['ownerSuperFeeSumModel'] != null) {
    data.ownerSuperFeeSumModel = json['ownerSuperFeeSumModel'] is String
        ? int.tryParse(json['ownerSuperFeeSumModel'])
        : json['ownerSuperFeeSumModel'].toInt();
  }
  if (json['waitDetail'] != null) {
    data.waitDetail = json['waitDetail'];
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  return data;
}

Map<String, dynamic> getIncomePageResponseDataToJson(
    GetIncomePageResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['status'] = entity.status;
  data['userId'] = entity.userId;
  data['payCode'] = entity.payCode;
  data['settleType'] = entity.settleType;
  data['income'] = entity.income;
  data['timeST'] = entity.timeST;
  data['timeIT'] = entity.timeIT;
  data['timeET'] = entity.timeET;
  data['type'] = entity.type;
  data['typeName'] = entity.typeName;
  data['merchantTypeName'] = entity.merchantTypeName;
  data['payTypeName'] = entity.payTypeName;
  data['merchantName'] = entity.merchantName;
  data['fromUserId'] = entity.fromUserId;
  data['minYearCount'] = entity.minYearCount;
  data['partner'] = entity.partner;
  data['star'] = entity.star;
  data['ownerId'] = entity.ownerId;
  data['ownerName'] = entity.ownerName;
  data['ownerStatus'] = entity.ownerStatus;
  data['ownerFiexd'] = entity.ownerFiexd;
  data['ownerYearCount'] = entity.ownerYearCount;
  data['ownerFeeSum'] = entity.ownerFeeSum;
  data['ownerSuperId'] = entity.ownerSuperId;
  data['ownerSuperName'] = entity.ownerSuperName;
  data['ownerSuperStatus'] = entity.ownerSuperStatus;
  data['ownerSuperFiexd'] = entity.ownerSuperFiexd;
  data['ownerSuperYearCount'] = entity.ownerSuperYearCount;
  data['ownerSuperFeeSum'] = entity.ownerSuperFeeSum;
  data['minFeeSum'] = entity.minFeeSum;
  data['minYearCountModel'] = entity.minYearCountModel;
  data['model'] = entity.model;
  data['ownerTimeModel'] = entity.ownerTimeModel;
  data['ownerSuperTimeModel'] = entity.ownerSuperTimeModel;
  data['ownerYearCountModel'] = entity.ownerYearCountModel;
  data['ownerFeeSumModel'] = entity.ownerFeeSumModel;
  data['ownerSuperYearCountModel'] = entity.ownerSuperYearCountModel;
  data['ownerSuperFeeSumModel'] = entity.ownerSuperFeeSumModel;
  data['waitDetail'] = entity.waitDetail;
  data['statusName'] = entity.statusName;
  data['time'] = entity.time;
  data['name'] = entity.name;
  return data;
}
