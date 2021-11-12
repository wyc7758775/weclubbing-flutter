import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/order_batch_request.dart';

/// 订单合并支付
class OrderBatchPayController extends GetxController {
  /// 初始化
  OrderBatchPayController();

  /// 支付模块
  final _payController = Get.put(PayController());

  /// 待支付的总金额
  final _orderAwaitPayPrice = 0.obs;

  ///
  int get orderAwaitPayPrice => _orderAwaitPayPrice.value;

  ///
  set orderAwaitPayPrice(int value) {
    _orderAwaitPayPrice(value);
  }

  /// 当前已经选择的订单组
  final _orders = <OrderInfoEntity>[].obs;

  ///
  List<OrderInfoEntity> get orders => _orders;

  ///
  set orders(List<OrderInfoEntity> list) {
    _orders(list);
  }

  /// 当前选择的订单数组
  final _referenceOrders = <OrderInfoEntity>[];

  ///
  List<OrderInfoEntity> get referenceOrders => _referenceOrders;

  ///
  set referenceOrders(List<OrderInfoEntity> list) {
    _orders(list);
  }

  /// 初始化数据
  void initData() {
    _referenceOrders.clear();
    _orders.clear();
    _orderAwaitPayPrice(0);
  }

  /// 增加总金额
  void addTotalPrice(int totalPrice) {
    final tempPrice = _orderAwaitPayPrice.value + totalPrice;
    _orderAwaitPayPrice(tempPrice);
  }

  /// 减少总金额
  void reduceTotalPrice(int totalPrice) {
    final tempPrice = _orderAwaitPayPrice.value - totalPrice;
    _orderAwaitPayPrice(tempPrice);
  }

  /// 当前是否显示批量支付入口
  /// 当前已经选择的订单
  void handleChangeOrder(OrderInfoEntity order) {
    print('数据item：${order.code}');
    for (var i in _orders) {
      if (i.code == order.code) {
        _referenceOrders.remove(i);
        reduceTotalPrice(order.totalPrice ?? 0);
        _orders(_referenceOrders);
        return;
      }
    }
    _referenceOrders.add(order);
    addTotalPrice(order.totalPrice ?? 0);
    _orders(_referenceOrders);
  }

  /// 获取订单合集
  String getOrderCodes() {
    List<String> orderCodes = [];
    for (var orderItem in _orders) {
      for (var productItem in orderItem.items!) {
        orderCodes.add(productItem.code ?? '');
      }
    }

    return orderCodes.join(',');
  }

  /// 去支付
  void pay() {
    _payController.paySubmit(
        type: BuyType.orderBatch,
        model: OrderBatchRequest(orderCodes: getOrderCodes()),
        callBack: (value) {
          Get.toNamed<dynamic>(GoodsPageKeys.paySuccess);
        });
  }
}
