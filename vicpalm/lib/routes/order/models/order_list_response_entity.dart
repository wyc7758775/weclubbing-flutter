import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';

///订单列表返回
class OrderListResponseEntity with JsonConvert<OrderListResponseEntity> {
  // late dynamic orderKey;
  // late dynamic orderSort;
  ///
  late String condition;
  // late dynamic filterKey;
  // late dynamic filter;
  // late dynamic extend;
  ///总数
  late int count;

  ///订单实体列表
  @JSONField(name: "list")
  late List<OrderInfoEntity> xList;

  ///
  late int index;

  ///
  late int limit;

  ///页
  late int page;

  ///
  late bool jumpEnable;

  ///
  late bool jumpDisable;

  ///
  late bool firstDisable;

  ///
  late bool prevDisable;

  ///
  late bool nextDisable;

  ///
  late bool lastDisable;
  // late dynamic searchValue;
}
