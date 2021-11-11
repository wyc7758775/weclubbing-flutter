import 'dart:convert';
import 'dart:core';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/customer_order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/logistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_profit_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/repositories/repositories.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 数据层服务
mixin OrderService {
  /// 网络请求
  final _orderRepository = OrderRepository();

  /// 用户控制器
  final _userController = UserController();

  /// 获取订单详情
  Future<OrderInfoEntity> getOrderInfoByCode(String code) async {
    late OrderInfoEntity orderInfoEntity;
    try {
      final _result = await _orderRepository.getOrderInfo(code);
      orderInfoEntity = _result.data!;
    } catch (e) {
      Logger().error(e);
    }
    return orderInfoEntity;
  }

  /// 获取所有订单列表
  Future<List<OrderInfoEntity>> getAllOrderList(
    String page,
    String keyword, [
    String? statuses,
    String? status,
    String? statusCode,
  ]) async {
    late ApiClientResult<OrderListResponseEntity> _result;
    try {
      _result = await _orderRepository.getOrderList(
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
  Future<void> delOrderByCode(String orderCodes) async {
    try {
      final _result = await _orderRepository.cancelOrder(orderCodes);
      Logger().error(_result.message);
    } catch (e) {
      Logger().error(e);
    }
  }

  ///客户订完完成
  Future<void> finishOrder(String orderCodes) async {
    try {
      final _result = await _orderRepository.finish(orderCodes);
      Logger().error(_result.message);
    } catch (e) {
      Logger().error(e);
    }
  }

  /// 查询物流search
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

  ///获取优惠券
  //operate 操作类型首次从购物车调起结算页传0；在结算页操作优惠券重新计算传1，默认0
  //ShoppingCartEntity
  // provinceCode省份code
  Future<void> getCoupon(String operate,
      List<ShoppingCartEntity> shoppingCartList, String provinceCode) async {
    //拼接参数  param 入参示例：
    // [{storeCode:xxxxxxx,carts:[{cartId:xx,couponIds:[xx,xx]}],couponCodes:[xxxx,xxxx]},
    // {storeCode:xxxxxxx,carts:[{cartId:xx,couponIds:[xx,xx]}],couponCodes:[xxxx,xxxx]}]
    List<Map<String, dynamic>> a = [];
    for (final element in shoppingCartList) {
      final map = <String, dynamic>{};
      final carts = <String, dynamic>{};
      map['storeCode'] = element.storeCode;
      for (final item in element.items) {
        carts['cartId'] = item.id;
        carts['couponIds'] = item.coupons;
      }
      map['carts'] = <dynamic>[];
      map['carts'].add(carts);
      map['couponCodes'] = <dynamic>[];
      a.add(map);
    }
    final jsonStringA = json.encode(a);
    if (_userController.userInfo.code != null) {
      final _result = await _orderRepository.getCartCoupon(
          _userController.userInfo.code!, '0', jsonStringA, '01020');
    }
  }

  /// 收益的交易详情获取订单数据
  Future<OrderInfoProfitEntity> getOrderDetailsByProfitService(
      {required String relationCode}) async {
    try {
      final result = await ApiClient().getResult<OrderInfoProfitEntity>(
          path: OrderApi.orderDetailsForProfit,
          query: <String, String>{"code": relationCode},
          showLoading: true);

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return OrderInfoProfitEntity();
  }

  /// 收益获取订单信息
  Future<CustomerOrderInfoEntity> getCustomerOrderInfoService(
      {required String orderCode}) async {
    try {
      final result = await ApiClient().getResult<CustomerOrderInfoEntity>(
          path: OrderApi.customerOrderInfo,
          query: <String, String>{"orderCode": orderCode},
          showLoading: true);

      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    return CustomerOrderInfoEntity();
  }
}
