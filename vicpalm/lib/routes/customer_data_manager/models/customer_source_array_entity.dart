import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class CustomerSourceArrayEntity with JsonConvert<CustomerSourceArrayEntity> {
	bool? result;
	String? resultCode;
	String? message;
	List<CustomerSourceArrayData>? data;
}

class CustomerSourceArrayData with JsonConvert<CustomerSourceArrayData> {
	dynamic id;
	String? userId;
	dynamic targetId;
	String? merchantCode;
	dynamic referees;
	dynamic day;
	String? type;
	dynamic text;
	String? batch;
	dynamic eventCode;
	dynamic nickName;
	dynamic img;
	dynamic phone;
	int? views;
	int? time;
	int? viewsShareUserNum;
	int? viewUserCount;
	int? stayTime;
	String? client;
	String? customerId;
	String? customer;
	String? customerHeadimg;
	dynamic platform;
	String? description;
	dynamic typeCode;
	dynamic role;
	int? todayUserNum;
	int? shares;
	int? customerNum;
	int? yesterdayViews;
	int? yesterdayShares;
	int? shareByMe;
	int? lastViewTime;
	int? income;
	int? amount;
	int? orderCount;
	@JSONField(name: "merchant_income")
	int? merchantIncome;
	@JSONField(name: "clerk_income")
	int? clerkIncome;
	@JSONField(name: "latest_buy_time")
	int? latestBuyTime;
	@JSONField(name: "aveStayTime_times")
	int? avestaytimeTimes;
}
