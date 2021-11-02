import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 填写的个人签署信息
class EsignPersonSignInfoEntity with JsonConvert<EsignPersonSignInfoEntity> {
	///
	String? createdTime;
	///
	String? modifiedTime;
	///
	String? accountId;
	/// 身份证姓名
	String? name;
	///
	String? thirdPartyUserId;
	///
	String? userId;
	///
	String? creator;
	///
	String? inviteCode;
	///
	String? phone;
	///
	dynamic sealId;
	///
	String? ideAddr;
	///
	String? ideFront;
	///
	String? ideBack;
	///
	String? url;
	///
	String? idNumber;
	///
	String? mobile;
	///
	int? accountType;
	///
	String? bankName;
	///
	String? bankCardNumber;
	///
	String? bankOpenName;
	///
	String? email;
	///
	String? templateName;
	///
	String? templateType;
}
