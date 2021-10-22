import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class BusinessTeamPartnerInfoEntity with JsonConvert<BusinessTeamPartnerInfoEntity> {
	int? role;
	BusinessTeamPartnerInfoSelfData? selfData;
	BusinessTeamPartnerInfoSubData? subData;
	String? headImg;
	String? name;
	String? clerkId;
	String? userId;
	int? subNum;
}

class BusinessTeamPartnerInfoSelfData with JsonConvert<BusinessTeamPartnerInfoSelfData> {
	int? brokerage;
	int? orderAmount;
	int? orderCount;
}

class BusinessTeamPartnerInfoSubData with JsonConvert<BusinessTeamPartnerInfoSubData> {
	int? brokerage;
	int? orderAmount;
	int? orderCount;
}
