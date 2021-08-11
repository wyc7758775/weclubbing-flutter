import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class OverviewUserResponseEntity with JsonConvert<OverviewUserResponseEntity> {
  @JSONField(name: "customerNum_today")
  int? customernumToday;
  @JSONField(name: "customerNum_yesterday")
  int? customernumYesterday;
  int? yseterdayView;
  @JSONField(name: "customerCount_30")
  int? customercount30;
  int? yseterdayIncome;
  @JSONField(name: "sum_customerCount")
  int? sumCustomercount;
  int? todayIncome;
  int? todayView;
  int? views;
  @JSONField(name: "customerCount_7")
  int? customercount7;
}
