import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class CustomerClerkListModelEntity with JsonConvert<CustomerClerkListModelEntity> {
	dynamic orderKey;
	dynamic orderSort;
	String? condition;
	dynamic filterKey;
	dynamic filter;
	dynamic extend;
	int? count;
	@JSONField(name: "list")
	List<CustomerClerkListModelList>? xList;
	int? index;
	int? limit;
	int? page;
	bool? jumpDisable;
	bool? firstDisable;
	bool? prevDisable;
	bool? nextDisable;
	bool? lastDisable;
	bool? jumpEnable;
	dynamic searchValue;
}

class CustomerClerkListModelList with JsonConvert<CustomerClerkListModelList> {
	dynamic id;
	String? userId;
	dynamic targetId;
	String? merchantCode;
	dynamic headImg;
	String? phone;
	dynamic name;
	String? customerId;
	String? customer;
	String? customerHeadimg;
	dynamic role;
	String? addr;
	String? keyPoint;
	int? views;
	int? time;
	int? viewUserCount;
	int? stayTime;
	int? shares;
	int? customerNum;
	int? lastViewTime;
	int? income;
	int? amount;
	int? orderCount;
	@JSONField(name: "parent_income")
	int? parentIncome;
	@JSONField(name: "merchant_income")
	int? merchantIncome;
	@JSONField(name: "clerk_income")
	int? clerkIncome;
	@JSONField(name: "latest_buy_time")
	int? latestBuyTime;
	dynamic title;
	int? liveShares;
	int? orderShares;
	int? userCount;
}
