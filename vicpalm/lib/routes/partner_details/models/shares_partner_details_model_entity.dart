import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class SharesPartnerDetailsModelEntity with JsonConvert<SharesPartnerDetailsModelEntity> {
	@JSONField(name: "sum_income")
	int? sumIncome;
	int? loginTime;
	String? headImg;
	@JSONField(name: "today_customerCount")
	int? todayCustomercount;
	List<SharesPartnerDetailsModelIncomeList>? incomeList;
	String? phone;
	@JSONField(name: "customer_count_list_7")
	List<SharesPartnerDetailsModelCustomerCountList7>? customerCountList7;
	@JSONField(name: "sum_customerCount")
	int? sumCustomercount;
	String? addr;
	String? userName;
	@JSONField(name: "productAndMerchant_shareNum")
	int? productandmerchantSharenum;
	@JSONField(name: "live_shareNum")
	int? liveSharenum;
}

class SharesPartnerDetailsModelIncomeList with JsonConvert<SharesPartnerDetailsModelIncomeList> {
	String? year;
	String? month;
	String? day;
	int? income;
	String? dayTime;
}

class SharesPartnerDetailsModelCustomerCountList7 with JsonConvert<SharesPartnerDetailsModelCustomerCountList7> {
	String? year;
	String? month;
	String? day;
	int? count;
	String? dayTime;
}
