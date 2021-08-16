import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class CustomerDetailsChartEntityEntity with JsonConvert<CustomerDetailsChartEntityEntity> {
	List<CustomerDetailsChartEntityCustomerPayList>? customerPayList;
	List<CustomerDetailsChartEntityShareList>? shareList;
}

class CustomerDetailsChartEntityCustomerPayList with JsonConvert<CustomerDetailsChartEntityCustomerPayList> {
	String? year;
	String? month;
	String? day;
	int? amount;
	int? income;
	String? dayTime;
}

class CustomerDetailsChartEntityShareList with JsonConvert<CustomerDetailsChartEntityShareList> {
	int? share;
	String? data;
}
