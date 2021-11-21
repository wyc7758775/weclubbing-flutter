import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';

unExamineInfoFromJson(UnExamineInfo data, Map<String, dynamic> json) {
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
        .map((v) => UnExamineInfoList().fromJson(v))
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

Map<String, dynamic> unExamineInfoToJson(UnExamineInfo entity) {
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

unExamineInfoListFromJson(UnExamineInfoList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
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
  if (json['memo'] != null) {
    data.memo = json['memo'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['relationType'] != null) {
    data.relationType = json['relationType'].toString();
  }
  if (json['relationCode'] != null) {
    data.relationCode = json['relationCode'].toString();
  }
  if (json['batchNum'] != null) {
    data.batchNum = json['batchNum'].toString();
  }
  if (json['result'] != null) {
    data.result = json['result'].toString();
  }
  if (json['serviceAmount'] != null) {
    data.serviceAmount = json['serviceAmount'] is String
        ? int.tryParse(json['serviceAmount'])
        : json['serviceAmount'].toInt();
  }
  if (json['isReaded'] != null) {
    data.isReaded = json['isReaded'] is String
        ? int.tryParse(json['isReaded'])
        : json['isReaded'].toInt();
  }
  if (json['payMode'] != null) {
    data.payMode = json['payMode'].toString();
  }
  if (json['summary'] != null) {
    data.summary = json['summary'].toString();
  }
  if (json['picture'] != null) {
    data.picture = json['picture'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['statusName'] != null) {
    data.statusName = json['statusName'].toString();
  }
  if (json['amountYuan'] != null) {
    data.amountYuan = json['amountYuan'].toString();
  }
  if (json['batchName'] != null) {
    data.batchName = json['batchName'].toString();
  }
  if (json['relation'] != null) {
    data.relation = UnExamineInfoListRelation().fromJson(json['relation']);
  }
  return data;
}

Map<String, dynamic> unExamineInfoListToJson(UnExamineInfoList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['status'] = entity.status;
  data['userId'] = entity.userId;
  data['createdTime'] = entity.createdTime;
  data['tradingTime'] = entity.tradingTime;
  data['settledTime'] = entity.settledTime;
  data['amount'] = entity.amount;
  data['memo'] = entity.memo;
  data['type'] = entity.type;
  data['relationType'] = entity.relationType;
  data['relationCode'] = entity.relationCode;
  data['batchNum'] = entity.batchNum;
  data['result'] = entity.result;
  data['serviceAmount'] = entity.serviceAmount;
  data['isReaded'] = entity.isReaded;
  data['payMode'] = entity.payMode;
  data['summary'] = entity.summary;
  data['picture'] = entity.picture;
  data['title'] = entity.title;
  data['statusName'] = entity.statusName;
  data['amountYuan'] = entity.amountYuan;
  data['batchName'] = entity.batchName;
  data['relation'] = entity.relation?.toJson();
  return data;
}

unExamineInfoListRelationFromJson(
    UnExamineInfoListRelation data, Map<String, dynamic> json) {
  if (json['price'] != null) {
    data.price = json['price'] is String
        ? double.tryParse(json['price'])
        : json['price'].toDouble();
  }
  if (json['num'] != null) {
    data.num =
        json['num'] is String ? int.tryParse(json['num']) : json['num'].toInt();
  }
  if (json['totalPrice'] != null) {
    data.totalPrice = json['totalPrice'] is String
        ? double.tryParse(json['totalPrice'])
        : json['totalPrice'].toDouble();
  }
  return data;
}

Map<String, dynamic> unExamineInfoListRelationToJson(
    UnExamineInfoListRelation entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['price'] = entity.price;
  data['num'] = entity.num;
  data['totalPrice'] = entity.totalPrice;
  return data;
}
