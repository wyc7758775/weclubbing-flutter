import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class MemberCardDetailsEntity with JsonConvert<MemberCardDetailsEntity> {
	String? id;
	String? createdTime;
	String? modifiedTime;
	String? code;
	String? vipStoreCode;
	String? headImg;
	String? mainImg;
	String? coverImg;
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
	MemberCardDetailsVipLevelInfo? vipLevelInfo;
	MemberCardDetailsNextVipLevelInfo? nextVipLevelInfo;
	String? nickname;
	String? phone;
	String? userHeadimg;
	String? userId;
	String? tips;
	String? storeCode;
	int? couponCount;
	int? storeHidden;
	int? storeStatus;
	String? statusEnum;
}

class MemberCardDetailsVipLevelInfo with JsonConvert<MemberCardDetailsVipLevelInfo> {
	int? initVal;
	int? modifiedTime;
	String? code;
	int? serialNum;
	String? vipStoreCode;
	String? name;
	int? createdTime;
	String? id;
	int? finalVal;
}

class MemberCardDetailsNextVipLevelInfo with JsonConvert<MemberCardDetailsNextVipLevelInfo> {
	int? initVal;
	int? modifiedTime;
	String? code;
	int? serialNum;
	String? vipStoreCode;
	String? name;
	int? createdTime;
	String? id;
	int? finalVal;
}
