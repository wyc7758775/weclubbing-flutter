import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class MemberCardListEntity with JsonConvert<MemberCardListEntity> {
	dynamic orderKey;
	dynamic orderSort;
	String? condition;
	dynamic filter;
	dynamic extend;
	int? count;
	@JSONField(name: "list")
	List<MemberCardListList>? xList;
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

class MemberCardListList with JsonConvert<MemberCardListList> {
	String? id;
	String? createdTime;
	String? modifiedTime;
	String? code;
	String? vipStoreCode;
	String? headImg;
	String? mainImg;
	dynamic coverImg;
	String? name;
	String? remarks;
	String? status;
	String? statusName;
	int? noDel;
	String? notes;
	int? growthValue;
	int? integral;
	int? balance;
	String? balanceYuan;
	dynamic vipLevelInfo;
	dynamic nextVipLevelInfo;
	dynamic nickname;
	dynamic phone;
	dynamic userHeadimg;
	dynamic userId;
	dynamic tips;
	String? storeCode;
	int? couponCount;
	int? storeHidden;
	int? storeStatus;
	String? statusEnum;
}
