import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class BusinessTeamPartnerListEntity with JsonConvert<BusinessTeamPartnerListEntity> {
	dynamic orderKey;
	dynamic orderSort;
	String? condition;
	dynamic filterKey;
	dynamic filter;
	dynamic extend;
	int? count;
	@JSONField(name: "list")
	List<BusinessTeamPartnerListList>? xList;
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

class BusinessTeamPartnerListList with JsonConvert<BusinessTeamPartnerListList> {
	String? merchantCode;
	int? role;
	int? orderAmount;
	String? headimg;
	String? name;
	int? orderCount;
	int? clerkId;
	int? commission;
	int? userId;
	int? subNum;
	String? userCode;
}
