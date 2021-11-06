import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_delete_entity.dart';

/// 数据层服务
mixin MainService {
  /// 删除订单
  /// * 参数
  /// * [orderCode] 类型: [String], 必填, 文件Id，从协议列表接口中获取
  Future<OrderDeleteEntity?> deleteOrder(String orderCode) async {
    try {
      final result = await ApiClient().postResult<OrderDeleteEntity>(
          path: OrderApiKeys.deleteOrder,
          query: <String, String>{
            "orderCode": orderCode,
          });

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'deleteOrder',
        error: e,
      );
    }
  }

  /**
   * 取消订单
   * @orderCodes * 多个订单以逗号相隔
   * */
  ///
  Future<OrderDeleteEntity?> cancelOrder(String orderCodes) async {
    try {
      final result = await ApiClient().postResult<OrderDeleteEntity>(
          path: OrderApiKeys.cancel,
          query: <String, String>{
            "orderCodes": orderCodes,
          });

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'deleteOrder',
        error: e,
      );
    }
  }
}
