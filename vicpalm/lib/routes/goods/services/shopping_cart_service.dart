import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/repositories/shopping_cart_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

///数据服务层
mixin ShoppingCartService {
  ///网络请求
  final _shoppingCartRepository = ShoppingCartRepository();

  ///用户控制器
  final _userController = Get.find<UserController>();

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

  ///更新购物车数量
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

  ///添加购物车
  //onshelfCode上架code
  // eventCode活动code
  // num  添加数量数量
  // kuPropertiessku特征码例如： default=默认
  Future<bool> addShoppingCart(
      String eventCode, String skuProperties, String onshelfCode, int num,
      {String? address,
      String? phone,
      String? linkman,
      String? customerOrderMemo,
      String? refUserCode,
      String? startDeliveryTime,
      String? endDeliveryTime}) async {
    bool result = true;
    try {
      final _result = await _shoppingCartRepository.addCart(
        eventCode,
        skuProperties,
        onshelfCode,
        num,
        address: address,
        phone: phone,
        linkman: linkman,
        customerOrderMemo: customerOrderMemo,
        refUserCode: refUserCode,
        startDeliveryTime: startDeliveryTime,
        endDeliveryTime: endDeliveryTime,
      );
      result = _result.result;
    } catch (e) {
      Logger().debug(e);
    }
    return result;
  }

  ///获取购物车数量
  Future<String> getCount() async {
    late String data;
    if (_userController.userId != null) {
      try {
        final _result = await _shoppingCartRepository.getShoppingCartCount();
        if (_result.data != null) {
          data = _result.data!.toString();
        } else {
          data = '';
        }
      } catch (e) {
        Logger().debug(e.toString());
      }
    }
    return data;
  }

  var code = '';
}
