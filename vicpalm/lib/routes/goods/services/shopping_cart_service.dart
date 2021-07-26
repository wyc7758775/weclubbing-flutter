import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_response.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/repositories/shopping_cart_repository.dart';

///数据服务层
mixin ShoppingCartService {
  ///网络请求
  final _shoppingCartRepository = ShoppingCartRepository();

  ///获取购物车列表
  Future<ShoppingCartResponse> getShoppingCartList(String userId) async {
    late ShoppingCartResponse _shoppingCartResponse;
    try {
      _shoppingCartResponse = await _shoppingCartRepository.getCartList(userId);
    } catch (e) {
      Logger().debug(e);
    }
    return _shoppingCartResponse;
  }

  ///删除购物车
  Future<void> delShoppingCartList(String userId, List<String> list) async {
    try {
      await _shoppingCartRepository.delCart(
          userId, const JsonEncoder().convert(list));
    } catch (e) {
      Logger().debug(e);
    }
  }

  ///删除购物车
  Future<void> upShoppingCartNum(
    String userId,
    String cartCode,
    int num,
  ) async {
    try {
      await _shoppingCartRepository.updateNum(userId, cartCode, num);
    } catch (e) {
      Logger().debug(e);
    }
  }
}
