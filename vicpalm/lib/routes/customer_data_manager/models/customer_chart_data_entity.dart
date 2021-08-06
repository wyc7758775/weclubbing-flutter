import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class CustomerChartDataEntity with JsonConvert<CustomerChartDataEntity> {
	bool? firstAndRepeatStatus;
	List<CustomerChartDataAttract>? attract;
	List<CustomerChartDataOrder>? order;
}

class CustomerChartDataAttract with JsonConvert<CustomerChartDataAttract> {
	String? date;
	@JSONField(name: "firstBuy_count")
	int? firstbuyCount;
	@JSONField(name: "repeatBuy_count")
	int? repeatbuyCount;
}

class CustomerChartDataOrder with JsonConvert<CustomerChartDataOrder> {
	String? date;
	@JSONField(name: "pay_count")
	int? payCount;
	@JSONField(name: "down_count")
	int? downCount;
}
