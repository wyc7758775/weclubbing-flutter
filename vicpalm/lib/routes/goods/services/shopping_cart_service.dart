import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/repositories/shopping_cart_repository.dart';

///数据服务层
mixin ShoppingCartService {
  ///网络请求
  final _shoppingCartRepository = ShoppingCartRepository();

  ///获取购物车列表
  Future<List<ShoppingCartEntity>> getShoppingCartList(String userId) async {
    late List<ShoppingCartEntity> _shoppingCartEntity;
    try {
      final _result = await _shoppingCartRepository.getCartList(userId);
      if (_result.data != null) {
        _shoppingCartEntity = _result.data!;
      } else {
        _shoppingCartEntity = [];
      }
    } catch (e) {
      Logger().debug(e);
    }
    return _shoppingCartEntity;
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
