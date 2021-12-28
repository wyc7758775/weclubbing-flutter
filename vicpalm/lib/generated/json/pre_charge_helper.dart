import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/pre_charge.dart';

preChargeFromJson(PreCharge data, Map<String, dynamic> json) {
  if (json['orderKey'] != null) {
    data.orderKey = json['orderKey'];
  }
  if (json['orderSort'] != null) {
    data.orderSort = json['orderSort'];
  }
  if (json['condition'] != null) {
    data.condition = json['condition'].toString();
  }
  if (json['filterKey'] != null) {
    data.filterKey = json['filterKey'];
  }
  if (json['filter'] != null) {
    data.filter = json['filter'];
  }
  if (json['extend'] != null) {
    data.extend = json['extend'];
  }
  if (json['count'] != null) {
    data.count = json['count'] is String
        ? int.tryParse(json['count'])
        : json['count'].toInt();
  }
  if (json['list'] != null) {
    data.xList =
        (json['list'] as List).map((v) => PreChargeList().fromJson(v)).toList();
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
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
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
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'];
  }
  return data;
}

Map<String, dynamic> preChargeToJson(PreCharge entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderKey'] = entity.orderKey;
  data['orderSort'] = entity.orderSort;
  data['condition'] = entity.condition;
  data['filterKey'] = entity.filterKey;
  data['filter'] = entity.filter;
  data['extend'] = entity.extend;
  data['count'] = entity.count;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['lastDisable'] = entity.lastDisable;
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['jumpEnable'] = entity.jumpEnable;
  data['searchValue'] = entity.searchValue;
  return data;
}

preChargeListFromJson(PreChargeList data, Map<String, dynamic> json) {
  if (json['recharge'] != null) {
    data.recharge = json['recharge'] is String
        ? int.tryParse(json['recharge'])
        : json['recharge'].toInt();
  }
  if (json['expend'] != null) {
    data.expend = json['expend'] is String
        ? int.tryParse(json['expend'])
        : json['expend'].toInt();
  }
  if (json['keyName'] != null) {
    data.keyName = json['keyName'].toString();
  }
  if (json['value'] != null) {
    data.value = (json['value'] as List)
        .map((v) => PreChargeListValue().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> preChargeListToJson(PreChargeList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['recharge'] = entity.recharge;
  data['expend'] = entity.expend;
  data['keyName'] = entity.keyName;
  data['value'] = entity.value?.map((v) => v.toJson())?.toList();
  return data;
}

preChargeListValueFromJson(PreChargeListValue data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  if (json['nickname'] != null) {
    data.nickname = json['nickname'].toString();
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  if (json['headImg'] != null) {
    data.headImg = json['headImg'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['merchantName'] != null) {
    data.merchantName = json['merchantName'].toString();
  }
  if (json['amount'] != null) {
    data.amount = json['amount'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['remark'] != null) {
    data.remark = json['remark'].toString();
  }
  if (json['relationCode'] != null) {
    data.relationCode = json['relationCode'].toString();
  }
  if (json['couponCode'] != null) {
    data.couponCode = json['couponCode'];
  }
  if (json['couponName'] != null) {
    data.couponName = json['couponName'];
  }
  if (json['cardCode'] != null) {
    data.cardCode = json['cardCode'];
  }
  return data;
}

Map<String, dynamic> preChargeListValueToJson(PreChargeListValue entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['nickname'] = entity.nickname;
  data['userCode'] = entity.userCode;
  data['headImg'] = entity.headImg;
  data['phone'] = entity.phone;
  data['merchantCode'] = entity.merchantCode;
  data['merchantName'] = entity.merchantName;
  data['amount'] = entity.amount;
  data['type'] = entity.type;
  data['time'] = entity.time;
  data['remark'] = entity.remark;
  data['relationCode'] = entity.relationCode;
  data['couponCode'] = entity.couponCode;
  data['couponName'] = entity.couponName;
  data['cardCode'] = entity.cardCode;
  return data;
}
