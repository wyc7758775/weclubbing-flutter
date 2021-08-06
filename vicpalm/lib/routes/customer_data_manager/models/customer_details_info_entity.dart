import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class CustomerDetailsInfoEntity with JsonConvert<CustomerDetailsInfoEntity> {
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
