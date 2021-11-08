import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class SysMsgEntity with JsonConvert<SysMsgEntity> {
	dynamic orderKey;
	dynamic orderSort;
	String? condition;
	dynamic filterKey;
	dynamic filter;
	dynamic extend;
	int? count;
	@JSONField(name: "list")
	List<SysMsgList>? xList;
	int? index;
	int? limit;
	int? page;
	bool? prevDisable;
	bool? nextDisable;
	bool? lastDisable;
	bool? firstDisable;
	bool? jumpEnable;
	bool? jumpDisable;
	dynamic searchValue;
}

class SysMsgList with JsonConvert<SysMsgList> {
	String? id;
	String? userId;
	String? msgType;
	String? msgName;
	String? title;
	String? content;
	String? type;
	String? json;
	int? permission;
	int? roleSaleClerk;
	int? roleSaleManager;
	dynamic roleMerchantType;
	int? isRead;
	int? createdTime;
	int? modifiedTime;
	int? roleMerchant;
	int? roleChannel;
	int? roleUltimate;
	String? tableIndex;
}
