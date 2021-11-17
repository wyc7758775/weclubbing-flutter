import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';

///数据服务层
mixin ShoppingCartService {
  ///获取购物车列表
  Future<List<ShoppingCartEntity>> getShoppingCartList() async {
    try {
      final _result = await ApiClient()
          .getResult<List<ShoppingCartEntity>>(path: GoodsApi.cartList);
      return _result.data ?? [];
    } on Exception catch (e) {
      Logger().debug('getShoppingCartList', error: e);
    }
    return [];
  }

  ///删除购物车
  Future<ApiClientResult> delShoppingCartList(List<String> list) async {
    try {
      final _result = await ApiClient().postResult<ResultInfo>(
          path: GoodsApi.delCart,
          query: <String, String>{"ids": json.encode(list)},
          showLoading: true);
      return _result;
    } on Exception catch (e) {
      Logger().debug('delShoppingCartList', error: e);
    }
    return const ApiClientResult<dynamic>();
  }

  ///更新购物车数量
  Future<void> upShoppingCartNum(String cartCode, int num) async {
    await ApiClient().postResult<ResultInfo>(
        path: GoodsApi.updateNum,
        query: <String, dynamic>{"cartCode": cartCode, "num": num});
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
    final queryParameters = <String, dynamic>{
      'eventCode': eventCode,
      'skuProperties': skuProperties,
      'onshelfCode': onshelfCode,
      'num': num,
      'address': address,
      'phone': phone,
      'linkman': linkman,
      'customerOrderMemo': customerOrderMemo,
      'refUserCode': refUserCode,
      'startDeliveryTime': startDeliveryTime,
      'endDeliveryTime': endDeliveryTime
    };
    queryParameters.removeWhere((key, dynamic value) => value == null);
    final _result = await ApiClient().postResult<ResultInfo>(
        path: GoodsApi.addCart, query: queryParameters, showLoading: true);
    return _result.result;
  }

  /// 获取购物车数量
  ///
  /// wzj 2021/10/28 16:26
  ///
  /// 参数：
  ///
  ///
  /// 结果：
  ///
  /// * [String] - 购物车数量
  ///
  Future<String> getCount() async {
    try {
      final _result =
          await ApiClient().getResult<int>(path: GoodsApi.shoppingCartCount);
      return (_result.data ?? '').toString();
    } on Exception catch (e) {
      Logger().debug('getCount', error: e);
    }
    return '';
  }
}
