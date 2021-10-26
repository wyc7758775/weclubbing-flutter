import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class PersonalAcEntity with JsonConvert<PersonalAcEntity> {
	String? id;
	int? createdTime;
	int? modifiedTime;
	int? status;
	String? userId;
	String? type;
	dynamic name;
	dynamic urls;
	String? url;
	dynamic memo;
	dynamic operatorId;
	dynamic operatorTime;
	int? audit;
	dynamic validST;
	dynamic validET;
	dynamic batchCode;
	dynamic bankCardData;
	dynamic corpName;
	dynamic corpIdCard;
	dynamic corpIdCardPic;
	dynamic corpValidST;
	dynamic corpValidET;
	dynamic authorizationDate;
}
