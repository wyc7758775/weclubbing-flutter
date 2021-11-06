import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 说明: 订单合并支付
class OrderBatchRequest with JsonConvert<OrderBatchRequest> {
  /// 订单数组.join(',')
  String? orderCodes;

  /// 支付类型编号
  String? frpCode;

  /// 构造函数
  OrderBatchRequest({this.orderCodes, this.frpCode});
}
