import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';
///合伙人模型
class MemberListModelEntity with JsonConvert<MemberListModelEntity> {
	dynamic orderKey;
	dynamic orderSort;
	String? condition;
	dynamic filterKey;
	dynamic filter;
	dynamic extend;
	int? count;
	@JSONField(name: "list")
	List<MemberListModelList>? xList;
	int? index;
	int? limit;
	int? page;
	bool? firstDisable;
	bool? prevDisable;
	bool? nextDisable;
	bool? lastDisable;
	bool? jumpDisable;
	bool? jumpEnable;
	dynamic searchValue;
}

class MemberListModelList with JsonConvert<MemberListModelList> {
	dynamic id;
	String? userId;
	String? targetId;
	String? merchantCode;
	String? headImg;
	String? phone;
	String? name;
	dynamic customerId;
	dynamic customer;
	dynamic customerHeadimg;
	String? role;
	String? addr;
	dynamic keyPoint;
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
