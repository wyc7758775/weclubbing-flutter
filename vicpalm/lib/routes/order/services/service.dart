import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/logistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/repositories/repositories.dart';

/// 数据层服务
mixin OrderService {
  ///网络请求
  final _orderRepository = OrderRepository();

  ///获取订单详情
  Future<OrderInfoEntity> getOrderInfoByCode(String userId, String code) async {
    late OrderInfoEntity orderInfoEntity;
    try {
      final _result = await _orderRepository.getOrderInfo(userId, code);
      orderInfoEntity = _result.data!;
    } catch (e) {
      Logger().error(e);
    }
    return orderInfoEntity;
  }

  ///获取所有订单列表
  Future<List<OrderInfoEntity>> getAllOrderList(
    String userId,
    String page,
    String keyword, [
    String? statuses,
    String? status,
    String? statusCode,
  ]) async {
    late ApiClientResult<OrderListResponseEntity> _result;
    try {
      _result = await _orderRepository.getOrderList(
        userId,
        page,
        '10',
        statuses,
        status,
        statusCode,
        keyword,
      );
    } catch (e) {
      Logger().error(e);
    }
    if (_result.data!.xList.isNotEmpty) {
      return _result.data!.xList;
    } else {
      return [];
    }
  }

  ///获取订单详情
  Future<void> delOrderByCode(String userId, String orderCodes) async {
    try {
      final _result = await _orderRepository.cancelOrder(userId, orderCodes);
      Logger().error(_result.message);
    } catch (e) {
      Logger().error(e);
    }
  }

  ///客户订完完成
  Future<void> finishOrder(String userId, String orderCodes) async {
    try {
      final _result = await _orderRepository.finish(userId, orderCodes);
      Logger().error(_result.message);
    } catch (e) {
      Logger().error(e);
    }
  }

  ///search
  Future<LogisticsEntity> getLogisticsInformation(String num) async {
    late LogisticsEntity logisticsEntity;
    try {
      final _result = await _orderRepository.search(num);
      if (_result.result) {
        logisticsEntity = _result.data!;
      } else {
        logisticsEntity = LogisticsEntity();
      }
    } catch (e) {
      Logger().debug(e);
    }
    return logisticsEntity;
  }
}
