import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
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
}
