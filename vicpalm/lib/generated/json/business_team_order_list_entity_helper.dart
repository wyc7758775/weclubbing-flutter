import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';

businessTeamOrderListEntityFromJson(
    BusinessTeamOrderListEntity data, Map<String, dynamic> json) {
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
    data.xList = (json['list'] as List)
        .map((v) => BusinessTeamOrderListList().fromJson(v))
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
  if (json['nextDisable'] != null) {
    data.nextDisable = json['nextDisable'];
  }
  if (json['lastDisable'] != null) {
    data.lastDisable = json['lastDisable'];
  }
  if (json['firstDisable'] != null) {
    data.firstDisable = json['firstDisable'];
  }
  if (json['prevDisable'] != null) {
    data.prevDisable = json['prevDisable'];
  }
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'];
  }
  return data;
}

Map<String, dynamic> businessTeamOrderListEntityToJson(
    BusinessTeamOrderListEntity entity) {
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
  data['jumpEnable'] = entity.jumpEnable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['jumpDisable'] = entity.jumpDisable;
  data['searchValue'] = entity.searchValue;
  return data;
}

businessTeamOrderListListFromJson(
    BusinessTeamOrderListList data, Map<String, dynamic> json) {
  if (json['brokerage'] != null) {
    data.brokerage = json['brokerage'] is String
        ? int.tryParse(json['brokerage'])
        : json['brokerage'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['totalPrice'] != null) {
    data.totalPrice = json['totalPrice'] is String
        ? int.tryParse(json['totalPrice'])
        : json['totalPrice'].toInt();
  }
  if (json['num'] != null) {
    data.num =
        json['num'] is String ? int.tryParse(json['num']) : json['num'].toInt();
  }
  if (json['beginTime'] != null) {
    data.beginTime = json['beginTime'] is String
        ? int.tryParse(json['beginTime'])
        : json['beginTime'].toInt();
  }
  if (json['productUrl'] != null) {
    data.productUrl = json['productUrl'].toString();
  }
  if (json['productName'] != null) {
    data.productName = json['productName'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> businessTeamOrderListListToJson(
    BusinessTeamOrderListList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['brokerage'] = entity.brokerage;
  data['code'] = entity.code;
  data['totalPrice'] = entity.totalPrice;
  data['num'] = entity.num;
  data['beginTime'] = entity.beginTime;
  data['productUrl'] = entity.productUrl;
  data['productName'] = entity.productName;
  data['url'] = entity.url;
  return data;
}
