import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';
///代理商模型
class AgentListModelEntity with JsonConvert<AgentListModelEntity> {
	dynamic orderKey;
	dynamic orderSort;
	String? condition;
	dynamic filterKey;
	dynamic filter;
	dynamic extend;
	int? count;
	@JSONField(name: "list")
	List<AgentListModelList>? xList;
	int? index;
	int? limit;
	int? page;
	bool? jumpEnable;
	bool? jumpDisable;
	bool? firstDisable;
	bool? prevDisable;
	bool? nextDisable;
	bool? lastDisable;
	dynamic searchValue;
}

class AgentListModelList with JsonConvert<AgentListModelList> {
	String? type;
	String? userId;
	String? masterMerchant;
	String? slaveMerchant;
	String? headImg;
	String? phone;
	dynamic userName;
	String? merchantName;
	String? address;
	String? lng;
	String? lat;
	int? orderCount;
	int? time;
	int? amount;
	int? storeIncome;
	int? userCount;
	int? agentProductCount;
}
