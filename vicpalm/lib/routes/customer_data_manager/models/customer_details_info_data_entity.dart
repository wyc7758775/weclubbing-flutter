import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class CustomerDetailsInfoDataEntity with JsonConvert<CustomerDetailsInfoDataEntity> {
	@JSONField(name: "clerk_30")
	int? clerk30;
	@JSONField(name: "news_30")
	int? news30;
	@JSONField(name: "detail_list_7")
	List<CustomerDetailsInfoDataDetailList7>? detailList7;
	int? bindings;
	@JSONField(name: "order_7")
	int? order7;
	@JSONField(name: "live_30")
	int? live30;
	@JSONField(name: "merchant_30")
	int? merchant30;
	@JSONField(name: "live_7")
	int? live7;
	@JSONField(name: "detail_list_30")
	List<CustomerDetailsInfoDataDetailList30>? detailList30;
	@JSONField(name: "clerk_7")
	int? clerk7;
	@JSONField(name: "merchant_7")
	int? merchant7;
	@JSONField(name: "news_7")
	int? news7;
	CustomerDetailsInfoDataDetail? detail;
	CustomerDetailsInfoDataUser? user;
	@JSONField(name: "order_30")
	int? order30;
}

class CustomerDetailsInfoDataDetailList7 with JsonConvert<CustomerDetailsInfoDataDetailList7> {
	String? year;
	String? month;
	String? day;
	int? amount;
	int? income;
	String? dayTime;
}

class CustomerDetailsInfoDataDetailList30 with JsonConvert<CustomerDetailsInfoDataDetailList30> {
	String? year;
	String? month;
	String? day;
	int? amount;
	int? income;
	String? dayTime;
}

class CustomerDetailsInfoDataDetail with JsonConvert<CustomerDetailsInfoDataDetail> {
	int? amount;
	int? income;
}

class CustomerDetailsInfoDataUser with JsonConvert<CustomerDetailsInfoDataUser> {
	String? userId;
	String? merchantCode;
	String? customerId;
	String? customer;
	String? customerHeadimg;
	String? phone;
	int? time;
	int? keyPoint;
	String? batch;
	String? type;
	String? locationName;
	String? locationAddr;
	dynamic role;
	int? loginTime;
	int? liveness;
	int? views;
}
