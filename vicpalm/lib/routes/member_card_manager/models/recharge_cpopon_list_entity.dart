import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class RechargeCpoponListEntity with JsonConvert<RechargeCpoponListEntity> {
	String? id;
	String? createdTime;
	String? modifiedTime;
	String? code;
	String? couponTemplateCode;
	dynamic storeCode;
	String? vipStoreCode;
	String? vipUserCode;
	String? isOverlay;
	double? recycleNum;
	String? typeCode;
	String? typeCodeName;
	double? meetPrice;
	double? rebatePrice;
	double? discount;
	double? cashAmount;
	String? sTime;
	String? eTime;
	String? status;
	String? statusName;
	String? couponName;
	double? meetPriceYuan;
	double? cashAmountYuan;
	double? rebatePriceYuan;
	double? discountYuan;
	List<String>? useRules;
	bool? checked;
	String? recommendUse;
	String? stime;
	String? etime;
	bool? bigCoupon;
	String? typeCodeEnum;
	String? statusEnum;
}
