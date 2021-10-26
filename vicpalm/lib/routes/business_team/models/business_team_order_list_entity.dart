import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class BusinessTeamOrderListEntity with JsonConvert<BusinessTeamOrderListEntity> {
	dynamic orderKey;
	dynamic orderSort;
	String? condition;
	dynamic filterKey;
	dynamic filter;
	dynamic extend;
	int? count;
	@JSONField(name: "list")
	List<BusinessTeamOrderListList>? xList;
	int? index;
	int? limit;
	int? page;
	bool? jumpEnable;
	bool? nextDisable;
	bool? lastDisable;
	bool? firstDisable;
	bool? prevDisable;
	bool? jumpDisable;
	dynamic searchValue;
}

class BusinessTeamOrderListList with JsonConvert<BusinessTeamOrderListList> {
	int? brokerage;
	String? code;
	int? totalPrice;
	int? num;
	int? beginTime;
	String? productUrl;
	String? productName;
	String? url;
}
