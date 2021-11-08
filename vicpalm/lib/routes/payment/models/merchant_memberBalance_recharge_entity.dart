import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class MerchantMemberBalanceRechargeEntity with JsonConvert<MerchantMemberBalanceRechargeEntity> {
	bool? result;
	String? resultCode;
	String? message;
	MerchantMemberBalanceRechargeData? data;
}

class MerchantMemberBalanceRechargeData with JsonConvert<MerchantMemberBalanceRechargeData> {
	dynamic orderNo;
	String? orderType;
	dynamic params;
	bool? needPay;
	dynamic data;
	dynamic amount;
	dynamic step;
	String? orderTypeEnum;
}
