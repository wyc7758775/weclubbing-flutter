import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class BankEntity with JsonConvert<BankEntity> {
	String? id;
	String? code;
	String? userCode;
	dynamic merchantCode;
	String? name;
	String? bankCard;
	dynamic bankName;
	dynamic bankCode;
	String? idCard;
	String? phone;
	double? isCompanyAccount;
	double? isDefault;
	String? bank;
	String? isCompanyAccountEnum;
	String? isDefaultEnum;
}
