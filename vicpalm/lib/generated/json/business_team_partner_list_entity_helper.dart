import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_list_entity.dart';

businessTeamPartnerListEntityFromJson(
    BusinessTeamPartnerListEntity data, Map<String, dynamic> json) {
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
        .map((v) => BusinessTeamPartnerListList().fromJson(v))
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

Map<String, dynamic> businessTeamPartnerListEntityToJson(
    BusinessTeamPartnerListEntity entity) {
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

businessTeamPartnerListListFromJson(
    BusinessTeamPartnerListList data, Map<String, dynamic> json) {
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'] is String
        ? int.tryParse(json['role'])
        : json['role'].toInt();
  }
  if (json['orderAmount'] != null) {
    data.orderAmount = json['orderAmount'] is String
        ? int.tryParse(json['orderAmount'])
        : json['orderAmount'].toInt();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['orderCount'] != null) {
    data.orderCount = json['orderCount'] is String
        ? int.tryParse(json['orderCount'])
        : json['orderCount'].toInt();
  }
  if (json['clerkId'] != null) {
    data.clerkId = json['clerkId'] is String
        ? int.tryParse(json['clerkId'])
        : json['clerkId'].toInt();
  }
  if (json['commission'] != null) {
    data.commission = json['commission'] is String
        ? int.tryParse(json['commission'])
        : json['commission'].toInt();
  }
  if (json['userId'] != null) {
    data.userId = json['userId'] is String
        ? int.tryParse(json['userId'])
        : json['userId'].toInt();
  }
  if (json['subNum'] != null) {
    data.subNum = json['subNum'] is String
        ? int.tryParse(json['subNum'])
        : json['subNum'].toInt();
  }
  if (json['userCode'] != null) {
    data.userCode = json['userCode'].toString();
  }
  return data;
}

Map<String, dynamic> businessTeamPartnerListListToJson(
    BusinessTeamPartnerListList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['merchantCode'] = entity.merchantCode;
  data['role'] = entity.role;
  data['orderAmount'] = entity.orderAmount;
  data['headimg'] = entity.headimg;
  data['name'] = entity.name;
  data['orderCount'] = entity.orderCount;
  data['clerkId'] = entity.clerkId;
  data['commission'] = entity.commission;
  data['userId'] = entity.userId;
  data['subNum'] = entity.subNum;
  data['userCode'] = entity.userCode;
  return data;
}
