import 'dart:convert';
import 'dart:core';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/cart_logistics_temple_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/shopping_cart_submit_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/repositories/repositories.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 数据层服务
mixin OrderMakeService {
  ///网络请求
  final _orderRepository = OrderRepository();

  ///用户控制器
  final _userController = UserController();

  ///获取优惠券
  //operate 操作类型首次从购物车调起结算页传0；在结算页操作优惠券重新计算传1，默认0
  //ShoppingCartEntity
  // provinceCode省份code

  //可能要去掉处理无法配送的商品
  Future<List<ShoppingCartSubmitResponseEntity>> getCoupon(
      String operate,
      List<ShoppingCartEntity> shoppingCartList,
      String provinceCode,
      Map<String, ShoppingCartSubmitResponseEntity> couponCodes) async {
    List<ShoppingCartSubmitResponseEntity> res = [];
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

      ///把对应的选择也传上去
      map['couponCodes'] =
          couponCodes[element.storeCode]?.currentUseVipCouponCodes ?? [];
      a.add(map);
    }
    final jsonStringA = json.encode(a);
    if (_userController.userInfo.code != null) {
      final _result = await _orderRepository.getCartCoupon(
          _userController.userInfo.code!, operate, jsonStringA, provinceCode);
      if (_result.result) {
        return _result.data!;
      }
    }
    return res;
  }

  /// 1、获取物流地址
  Future<List<CartLogisticsTempleEntity>> getLogisticsTemple(
    List<String> productCodes,
    String provinceCode,
  ) async {
    List<CartLogisticsTempleEntity> res = [];
    final Map<String, dynamic> params = <String, dynamic>{};
    params["productCodes"] = json.encode(productCodes);
    params["provinceCode"] = provinceCode;
    try {
      final _result =
          await ApiClient().getResult<List<CartLogisticsTempleEntity>>(
        path: OrderApi.logisticsTemples,
        query: params,
      );
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getLogisticsTemple',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return res;
  }
}
