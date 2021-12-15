import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_source_array_entity.dart';

customerSourceArrayEntityFromJson(
    CustomerSourceArrayEntity data, Map<String, dynamic> json) {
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
    data.data = (json['data'] as List)
        .map((v) => CustomerSourceArrayData().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> customerSourceArrayEntityToJson(
    CustomerSourceArrayEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['result'] = entity.result;
  data['resultCode'] = entity.resultCode;
  data['message'] = entity.message;
  data['data'] = entity.data?.map((v) => v.toJson())?.toList();
  return data;
}

customerSourceArrayDataFromJson(
    CustomerSourceArrayData data, Map<String, dynamic> json) {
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
  if (json['referees'] != null) {
    data.referees = json['referees'];
  }
  if (json['day'] != null) {
    data.day = json['day'];
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['text'] != null) {
    data.text = json['text'];
  }
  if (json['batch'] != null) {
    data.batch = json['batch'].toString();
  }
  if (json['eventCode'] != null) {
    data.eventCode = json['eventCode'];
  }
  if (json['nickName'] != null) {
    data.nickName = json['nickName'];
  }
  if (json['img'] != null) {
    data.img = json['img'];
  }
  if (json['phone'] != null) {
    data.phone = json['phone'];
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
  if (json['viewsShareUserNum'] != null) {
    data.viewsShareUserNum = json['viewsShareUserNum'] is String
        ? int.tryParse(json['viewsShareUserNum'])
        : json['viewsShareUserNum'].toInt();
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
  if (json['client'] != null) {
    data.client = json['client'].toString();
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
  if (json['platform'] != null) {
    data.platform = json['platform'];
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['typeCode'] != null) {
    data.typeCode = json['typeCode'];
  }
  if (json['role'] != null) {
    data.role = json['role'];
  }
  if (json['todayUserNum'] != null) {
    data.todayUserNum = json['todayUserNum'] is String
        ? int.tryParse(json['todayUserNum'])
        : json['todayUserNum'].toInt();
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
  if (json['yesterdayViews'] != null) {
    data.yesterdayViews = json['yesterdayViews'] is String
        ? int.tryParse(json['yesterdayViews'])
        : json['yesterdayViews'].toInt();
  }
  if (json['yesterdayShares'] != null) {
    data.yesterdayShares = json['yesterdayShares'] is String
        ? int.tryParse(json['yesterdayShares'])
        : json['yesterdayShares'].toInt();
  }
  if (json['shareByMe'] != null) {
    data.shareByMe = json['shareByMe'] is String
        ? int.tryParse(json['shareByMe'])
        : json['shareByMe'].toInt();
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
  if (json['aveStayTime_times'] != null) {
    data.avestaytimeTimes = json['aveStayTime_times'] is String
        ? int.tryParse(json['aveStayTime_times'])
        : json['aveStayTime_times'].toInt();
  }
  return data;
}

Map<String, dynamic> customerSourceArrayDataToJson(
    CustomerSourceArrayData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['userId'] = entity.userId;
  data['targetId'] = entity.targetId;
  data['merchantCode'] = entity.merchantCode;
  data['referees'] = entity.referees;
  data['day'] = entity.day;
  data['type'] = entity.type;
  data['text'] = entity.text;
  data['batch'] = entity.batch;
  data['eventCode'] = entity.eventCode;
  data['nickName'] = entity.nickName;
  data['img'] = entity.img;
  data['phone'] = entity.phone;
  data['views'] = entity.views;
  data['time'] = entity.time;
  data['viewsShareUserNum'] = entity.viewsShareUserNum;
  data['viewUserCount'] = entity.viewUserCount;
  data['stayTime'] = entity.stayTime;
  data['client'] = entity.client;
  data['customerId'] = entity.customerId;
  data['customer'] = entity.customer;
  data['customerHeadimg'] = entity.customerHeadimg;
  data['platform'] = entity.platform;
  data['description'] = entity.description;
  data['typeCode'] = entity.typeCode;
  data['role'] = entity.role;
  data['todayUserNum'] = entity.todayUserNum;
  data['shares'] = entity.shares;
  data['customerNum'] = entity.customerNum;
  data['yesterdayViews'] = entity.yesterdayViews;
  data['yesterdayShares'] = entity.yesterdayShares;
  data['shareByMe'] = entity.shareByMe;
  data['lastViewTime'] = entity.lastViewTime;
  data['income'] = entity.income;
  data['amount'] = entity.amount;
  data['orderCount'] = entity.orderCount;
  data['merchant_income'] = entity.merchantIncome;
  data['clerk_income'] = entity.clerkIncome;
  data['latest_buy_time'] = entity.latestBuyTime;
  data['aveStayTime_times'] = entity.avestaytimeTimes;
  return data;
}
