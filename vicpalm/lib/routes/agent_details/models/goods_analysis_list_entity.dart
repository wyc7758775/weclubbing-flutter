import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class GoodsAnalysisListEntity with JsonConvert<GoodsAnalysisListEntity> {
	dynamic orderKey;
	dynamic orderSort;
	String? condition;
	dynamic filterKey;
	dynamic filter;
	dynamic extend;
	int? count;
	@JSONField(name: "list")
	List<GoodsAnalysisListList>? xList;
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

class GoodsAnalysisListList with JsonConvert<GoodsAnalysisListList> {
	dynamic id;
	dynamic userId;
	dynamic targetId;
	String? merchantCode;
	String? headImg;
	dynamic phone;
	dynamic name;
	dynamic customerId;
	dynamic customer;
	dynamic customerHeadimg;
	dynamic role;
	dynamic addr;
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
	String? title;
	int? liveShares;
	int? orderShares;
	int? userCount;
}
