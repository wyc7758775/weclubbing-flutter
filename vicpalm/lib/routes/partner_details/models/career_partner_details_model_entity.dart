import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class CareerPartnerDetailsModelEntity with JsonConvert<CareerPartnerDetailsModelEntity> {
	@JSONField(name: "sum_income")
	int? sumIncome;
	int? loginTime;
	@JSONField(name: "sum_shareNum")
	int? sumSharenum;
	String? headImg;
	List<CareerPartnerDetailsModelIncomeList>? incomeList;
	@JSONField(name: "addShare_list_7")
	List<CareerPartnerDetailsModelAddshareList7>? addshareList7;
	String? phone;
	@JSONField(name: "today_shareNum")
	int? todaySharenum;
	String? userName;
	String? addr;
	@JSONField(name: "productAndMerchant_shareNum")
	int? productandmerchantSharenum;
	@JSONField(name: "live_shareNum")
	int? liveSharenum;
}

class CareerPartnerDetailsModelIncomeList with JsonConvert<CareerPartnerDetailsModelIncomeList> {
	String? year;
	String? month;
	String? day;
	int? income;
	String? dayTime;
}

class CareerPartnerDetailsModelAddshareList7 with JsonConvert<CareerPartnerDetailsModelAddshareList7> {
	String? data;
	int? num;
	String? type;
}
