import 'package:com_weclubbing_vicpalm/routes/card/models/browsing_records/get_clerk_customer_List_entity.dart';

getClerkCustomerListDataFromJson(
    GetClerkCustomerListData data, Map<String, dynamic> json) {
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
        .map((v) => GetClerkCustomerListDataList().fromJson(v))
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
  if (json['searchValue'] != null) {
    data.searchValue = json['searchValue'];
  }
  return data;
}

Map<String, dynamic> getClerkCustomerListDataToJson(
    GetClerkCustomerListData entity) {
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
  data['jumpDisable'] = entity.jumpDisable;
  data['firstDisable'] = entity.firstDisable;
  data['prevDisable'] = entity.prevDisable;
  data['nextDisable'] = entity.nextDisable;
  data['lastDisable'] = entity.lastDisable;
  data['searchValue'] = entity.searchValue;
  return data;
}

getClerkCustomerListDataListFromJson(
    GetClerkCustomerListDataList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'];
  }
  if (json['userId'] != null) {
    data.userId = json['userId'].toString();
  }
  if (json['targetId'] != null) {
    data.targetId = json['targetId'];
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['headImg'] != null) {
    data.headImg = json['headImg'];
  }
  if (json['phone'] != null) {
    data.phone = json['phone'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'];
  }
  if (json['customerId'] != null) {
    data.customerId = json['customerId'].toString();
  }
  if (json['customer'] != null) {
    data.customer = json['customer'].toString();
  }
  if (json['customerHeadimg'] != null) {
    data.customerHeadimg = json['customerHeadimg'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'];
  }
  if (json['addr'] != null) {
    data.addr = json['addr'].toString();
  }
  if (json['keyPoint'] != null) {
    data.keyPoint = json['keyPoint'].toString();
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
    data.parentIncome = json['parent_income'] is String
        ? int.tryParse(json['parent_income'])
        : json['parent_income'].toInt();
  }
  if (json['merchant_income'] != null) {
    data.merchantIncome = json['merchant_income'] is String
        ? int.tryParse(json['merchant_income'])
        : json['merchant_income'].toInt();
  }
  if (json['clerk_income'] != null) {
    data.clerkIncome = json['clerk_income'] is String
        ? int.tryParse(json['clerk_income'])
        : json['clerk_income'].toInt();
  }
  if (json['latest_buy_time'] != null) {
    data.latestBuyTime = json['latest_buy_time'] is String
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
  if (json['clerkShares'] != null) {
    data.clerkShares = json['clerkShares'] is String
        ? int.tryParse(json['clerkShares'])
        : json['clerkShares'].toInt();
  }
  if (json['newsShares'] != null) {
    data.newsShares = json['newsShares'] is String
        ? int.tryParse(json['newsShares'])
        : json['newsShares'].toInt();
  }
  if (json['merchantShares'] != null) {
    data.merchantShares = json['merchantShares'] is String
        ? int.tryParse(json['merchantShares'])
        : json['merchantShares'].toInt();
  }
  if (json['userCount'] != null) {
    data.userCount = json['userCount'] is String
        ? int.tryParse(json['userCount'])
        : json['userCount'].toInt();
  }
  return data;
}

Map<String, dynamic> getClerkCustomerListDataListToJson(
    GetClerkCustomerListDataList entity) {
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
  data['parent_income'] = entity.parentIncome;
  data['merchant_income'] = entity.merchantIncome;
  data['clerk_income'] = entity.clerkIncome;
  data['latest_buy_time'] = entity.latestBuyTime;
  data['title'] = entity.title;
  data['liveShares'] = entity.liveShares;
  data['orderShares'] = entity.orderShares;
  data['clerkShares'] = entity.clerkShares;
  data['newsShares'] = entity.newsShares;
  data['merchantShares'] = entity.merchantShares;
  data['userCount'] = entity.userCount;
  return data;
}
