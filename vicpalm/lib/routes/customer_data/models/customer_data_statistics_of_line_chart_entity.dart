import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

/// 客户统计数据柱状图
class CustomerDataStatisticsOfLineChartEntity
    with JsonConvert<CustomerDataStatisticsOfLineChartEntity> {
  ///
  bool? firstAndRepeatStatus;

  ///
  List<CustomerDataStatisticsOfLineChartAttract>? attract;

  ///
  List<CustomerDataStatisticsOfLineChartOrder>? order;
}

///
class CustomerDataStatisticsOfLineChartAttract
    with JsonConvert<CustomerDataStatisticsOfLineChartAttract> {
  ///
  String? date;

  ///
  @JSONField(name: "firstBuy_count")
  int? firstbuyCount;

  ///
  @JSONField(name: "repeatBuy_count")
  int? repeatbuyCount;
}

///
class CustomerDataStatisticsOfLineChartOrder
    with JsonConvert<CustomerDataStatisticsOfLineChartOrder> {
  ///
  String? date;

  ///
  @JSONField(name: "pay_count")
  int? payCount;

  ///
  @JSONField(name: "down_count")
  int? downCount;
}
