import 'package:com_weclubbing_vicpalm/routes/member_manager/models/get_clerk_response_entity.dart';

getClerkResponseEntityFromJson(
    GetClerkResponseEntity data, Map<String, dynamic> json) {
  if (json['result'] != null) {
    data.result = json['result'];
  }
  if (json['resultCode'] != null) {
    data.resultCode = json['resultCode'].toString();
  }
  if (json['message'] != null) {
    data.message = json['message'].toString();
  }
  if (json['data'] != null) {
    data.data = GetClerkResponseData().fromJson(json['data']);
  }
  return data;
}

Map<String, dynamic> getClerkResponseEntityToJson(
    GetClerkResponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data.toJson();
  return data;
}

getClerkResponseDataFromJson(
    GetClerkResponseData data, Map<String, dynamic> json) {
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
    data.list =
        (json['list'] as List).map((v) => ClerkModel().fromJson(v)).toList();
  }
  if (json['index'] != null) {
    data.index = json['index'];
  }
  if (json['limit'] != null) {
    data.limit = json['limit'];
  }
  if (json['page'] != null) {
    data.page = json['page'];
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
  if (json['jumpDisable'] != null) {
    data.jumpDisable = json['jumpDisable'];
  }
  if (json['jumpEnable'] != null) {
    data.jumpEnable = json['jumpEnable'];
  }
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'];
  }
  return data;
}

Map<String, dynamic> getClerkResponseDataToJson(GetClerkResponseData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['orderKey'] = entity.orderKey;
  data['orderSort'] = entity.orderSort;
  data['condition'] = entity.condition;
  data['filterKey'] = entity.filterKey;
  data['filter'] = entity.filter;
  data['extend'] = entity.extend;
  data['count'] = entity.count;
  data['list'] = entity.list.map((v) => v.toJson()).toList();
  data['index'] = entity.index;
  data['limit'] = entity.limit;
  data['page'] = entity.page;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['jumpDisable'] = entity.jumpDisable;
  data['jumpEnable'] = entity.jumpEnable;
  data['searchValue'] = entity.searchValue;
  return data;
}

clerkModelFromJson(ClerkModel data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'];
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['targetId'] != null) {
    data.targetId = json['targetId'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['headImg'] != null) {
    data.headImg = json['headImg'].toString();
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['customerId'] != null) {
    data.customerId = json['customerId'];
  }
  if (json['customer'] != null) {
    data.customer = json['customer'];
  }
  if (json['customerHeadimg'] != null) {
    data.customerHeadimg = json['customerHeadimg'];
  }
  if (json['role'] != null) {
    data.role = json['role'].toString();
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['keyPoint'] != null) {
    data.keyPoint = json['keyPoint'];
  }
  if (json['views'] != null) {
    data.views = json['views'] is String
        ? int.tryParse(json['views'])
        : json['views'].toInt();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['viewUserCount'] != null) {
    data.viewUserCount = json['viewUserCount'] is String
        ? int.tryParse(json['viewUserCount'])
        : json['viewUserCount'].toInt();
  }
  if (json['stayTime'] != null) {
    data.stayTime = json['stayTime'] is String
        ? int.tryParse(json['stayTime'])
        : json['stayTime'].toInt();
  }
  if (json['shares'] != null) {
    data.shares = json['shares'] is String
        ? int.tryParse(json['shares'])
        : json['shares'].toInt();
  }
  if (json['customerNum'] != null) {
    data.customerNum = json['customerNum'] is String
        ? int.tryParse(json['customerNum'])
        : json['customerNum'].toInt();
  }
  if (json['lastViewTime'] != null) {
    data.lastViewTime = json['lastViewTime'] is String
        ? int.tryParse(json['lastViewTime'])
        : json['lastViewTime'].toInt();
  }
  if (json['income'] != null) {
    data.income = json['income'] is String
        ? int.tryParse(json['income'])
        : json['income'].toInt();
  }
  if (json['amount'] != null) {
    data.amount = json['amount'] is String
        ? int.tryParse(json['amount'])
        : json['amount'].toInt();
  }
  if (json['orderCount'] != null) {
    data.orderCount = json['orderCount'] is String
        ? int.tryParse(json['orderCount'])
        : json['orderCount'].toInt();
  }
  if (json['parent_income'] != null) {
    data.parent_income = json['parent_income'] is String
        ? int.tryParse(json['parent_income'])
        : json['parent_income'].toInt();
  }
  if (json['merchant_income'] != null) {
    data.merchant_income = json['merchant_income'] is String
        ? int.tryParse(json['merchant_income'])
        : json['merchant_income'].toInt();
  }
  if (json['clerk_income'] != null) {
    data.clerk_income = json['clerk_income'] is String
        ? int.tryParse(json['clerk_income'])
        : json['clerk_income'].toInt();
  }
  if (json['latest_buy_time'] != null) {
    data.latest_buy_time = json['latest_buy_time'] is String
        ? int.tryParse(json['latest_buy_time'])
        : json['latest_buy_time'].toInt();
  }
  if (json['title'] != null) {
    data.title = json['title'];
  }
  if (json['liveShares'] != null) {
    data.liveShares = json['liveShares'] is String
        ? int.tryParse(json['liveShares'])
        : json['liveShares'].toInt();
  }
  if (json['orderShares'] != null) {
    data.orderShares = json['orderShares'] is String
        ? int.tryParse(json['orderShares'])
        : json['orderShares'].toInt();
  }
  if (json['userCount'] != null) {
    data.userCount = json['userCount'] is String
        ? int.tryParse(json['userCount'])
        : json['userCount'].toInt();
  }
  return data;
}

Map<String, dynamic> clerkModelToJson(ClerkModel entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['userId'] = entity.userId;
  data['targetId'] = entity.targetId;
  data['merchantCode'] = entity.merchantCode;
  data['headImg'] = entity.headImg;
  data['phone'] = entity.phone;
  data['name'] = entity.name;
  data['customerId'] = entity.customerId;
  data['customer'] = entity.customer;
  data['customerHeadimg'] = entity.customerHeadimg;
  data['role'] = entity.role;
  data['addr'] = entity.addr;
  data['keyPoint'] = entity.keyPoint;
  data['views'] = entity.views;
  data['time'] = entity.time;
  data['viewUserCount'] = entity.viewUserCount;
  data['stayTime'] = entity.stayTime;
  data['shares'] = entity.shares;
  data['customerNum'] = entity.customerNum;
  data['lastViewTime'] = entity.lastViewTime;
  data['income'] = entity.income;
  data['amount'] = entity.amount;
  data['orderCount'] = entity.orderCount;
  data['parent_income'] = entity.parent_income;
  data['merchant_income'] = entity.merchant_income;
  data['clerk_income'] = entity.clerk_income;
  data['latest_buy_time'] = entity.latest_buy_time;
  data['title'] = entity.title;
  data['liveShares'] = entity.liveShares;
  data['orderShares'] = entity.orderShares;
  data['userCount'] = entity.userCount;
  return data;
}
