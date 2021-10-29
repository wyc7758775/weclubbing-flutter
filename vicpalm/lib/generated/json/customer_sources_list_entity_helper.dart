import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_sources_list_entity.dart';

customerSourcesListEntityFromJson(CustomerSourcesListEntity data, Map<String, dynamic> json) {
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
				? double.tryParse(json['views'])
				: json['views'].toDouble();
	}
	if (json['time'] != null) {
		data.time = json['time'] is String
				? double.tryParse(json['time'])
				: json['time'].toDouble();
	}
	if (json['viewsShareUserNum'] != null) {
		data.viewsShareUserNum = json['viewsShareUserNum'] is String
				? double.tryParse(json['viewsShareUserNum'])
				: json['viewsShareUserNum'].toDouble();
	}
	if (json['viewUserCount'] != null) {
		data.viewUserCount = json['viewUserCount'] is String
				? double.tryParse(json['viewUserCount'])
				: json['viewUserCount'].toDouble();
	}
	if (json['stayTime'] != null) {
		data.stayTime = json['stayTime'] is String
				? double.tryParse(json['stayTime'])
				: json['stayTime'].toDouble();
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
		data.description = json['description'];
	}
	if (json['typeCode'] != null) {
		data.typeCode = json['typeCode'];
	}
	if (json['role'] != null) {
		data.role = json['role'];
	}
	if (json['todayUserNum'] != null) {
		data.todayUserNum = json['todayUserNum'] is String
				? double.tryParse(json['todayUserNum'])
				: json['todayUserNum'].toDouble();
	}
	if (json['shares'] != null) {
		data.shares = json['shares'] is String
				? double.tryParse(json['shares'])
				: json['shares'].toDouble();
	}
	if (json['customerNum'] != null) {
		data.customerNum = json['customerNum'] is String
				? double.tryParse(json['customerNum'])
				: json['customerNum'].toDouble();
	}
	if (json['yesterdayViews'] != null) {
		data.yesterdayViews = json['yesterdayViews'] is String
				? double.tryParse(json['yesterdayViews'])
				: json['yesterdayViews'].toDouble();
	}
	if (json['yesterdayShares'] != null) {
		data.yesterdayShares = json['yesterdayShares'] is String
				? double.tryParse(json['yesterdayShares'])
				: json['yesterdayShares'].toDouble();
	}
	if (json['shareByMe'] != null) {
		data.shareByMe = json['shareByMe'] is String
				? double.tryParse(json['shareByMe'])
				: json['shareByMe'].toDouble();
	}
	if (json['lastViewTime'] != null) {
		data.lastViewTime = json['lastViewTime'] is String
				? double.tryParse(json['lastViewTime'])
				: json['lastViewTime'].toDouble();
	}
	if (json['income'] != null) {
		data.income = json['income'] is String
				? double.tryParse(json['income'])
				: json['income'].toDouble();
	}
	if (json['amount'] != null) {
		data.amount = json['amount'] is String
				? double.tryParse(json['amount'])
				: json['amount'].toDouble();
	}
	if (json['orderCount'] != null) {
		data.orderCount = json['orderCount'] is String
				? double.tryParse(json['orderCount'])
				: json['orderCount'].toDouble();
	}
	if (json['merchant_income'] != null) {
		data.merchantIncome = json['merchant_income'] is String
				? double.tryParse(json['merchant_income'])
				: json['merchant_income'].toDouble();
	}
	if (json['clerk_income'] != null) {
		data.clerkIncome = json['clerk_income'] is String
				? double.tryParse(json['clerk_income'])
				: json['clerk_income'].toDouble();
	}
	if (json['latest_buy_time'] != null) {
		data.latestBuyTime = json['latest_buy_time'] is String
				? double.tryParse(json['latest_buy_time'])
				: json['latest_buy_time'].toDouble();
	}
	if (json['aveStayTime_times'] != null) {
		data.avestaytimeTimes = json['aveStayTime_times'] is String
				? double.tryParse(json['aveStayTime_times'])
				: json['aveStayTime_times'].toDouble();
	}
	return data;
}

Map<String, dynamic> customerSourcesListEntityToJson(CustomerSourcesListEntity entity) {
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