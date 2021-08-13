import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class CustomerOptEntity with JsonConvert<CustomerOptEntity> {
	@JSONField(name: "merchant_shares")
	int? merchantShares;
	@JSONField(name: "merchant_views")
	int? merchantViews;
	@JSONField(name: "clerk_views")
	int? clerkViews;
	@JSONField(name: "clerk_shares")
	int? clerkShares;
	@JSONField(name: "order_shares")
	int? orderShares;
	@JSONField(name: "order_views")
	int? orderViews;
}
